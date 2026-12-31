import 'dart:convert';
import 'dart:math' as math;

import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import 'package:invoiso/database/invoice_total_service.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/domain/invoice_calculator.dart';
import 'package:invoiso/domain/payment_receipt_numbers.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/custom_field_value.dart';
import 'package:invoiso/models/customer_credit.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/refund.dart';
import 'package:invoiso/utils/app_logger.dart';
import 'package:invoiso/utils/stock_qty.dart';

const _tag = 'ReturnService';
const _eps = InvoiceCalculator.moneyEpsilon;

/// Persistence + money/stock effects for return management (Credit / Debit
/// Notes). Callers build a fully-formed [Invoice] (type `Credit Note` /
/// `Debit Note`, `invoiceNumber` already assigned via
/// [InvoiceService.generateNextInvoiceNumber], items = the returned lines with
/// their `restocked` flags, `original*` / `returnReason` / `creditSettlement`
/// populated) and hand it here — mirrors [InvoiceService.insertInvoice].
class ReturnService {
  static final _dbHelper = DatabaseHelper();
  static const _uuid = Uuid();

  // ─────────────────────────────────────────────────────────────────────
  // Credit note (sales return)
  // ─────────────────────────────────────────────────────────────────────
  ///
  /// [replaceDraft]: finalizing a saved draft note — its draft row + lines
  /// (same id) are swapped for the final ones in the same transaction.
  ///
  /// Throws [ReturnExceedsLeftException], saving nothing, when a line returns
  /// more than its invoice has left.
  static Future<void> createCreditNote({
    required Invoice creditNote,
    Invoice? originalInvoice,
    RefundInput? immediateRefund,
    bool replaceDraft = false,
  }) async {
    assert(creditNote.type == 'Credit Note');
    final db = await _dbHelper.database;
    final settlement = creditNote.creditSettlement;
    final total = creditNote.total;

    await db.transaction((txn) async {
      await _checkQtyLeft(txn, creditNote);
      if (replaceDraft) await _deleteDraftRow(txn, creditNote.id);
      await txn.insert('invoices', _invoiceRow(creditNote));
      for (final item in creditNote.items) {
        await txn.insert('invoice_items', _itemRow(item, creditNote.id));
      }
      await InvoiceTotalService.store(txn, invoiceId: creditNote.id);
      await _restock(txn, creditNote, direction: 1);

      // Settlement — in the same transaction: a failure here leaves no note
      // and no restock behind, so Save can simply be pressed again (#164).
      switch (settlement) {
        case CreditSettlement.reduceInvoice:
          // As it is now: it may have been paid since the form loaded it.
          final current = originalInvoice == null
              ? null
              : await InvoiceService.getInvoiceById(originalInvoice.id, ex: txn);
          final applied = current == null
              ? 0.0
              : math.min(total, current.outstandingBalance);
          if (current != null && applied > _eps) {
            await PaymentService.addPayment(
              invoice: current,
              amountPaid: applied,
              datePaid: creditNote.date,
              paymentMethod: 'Credit Note',
              notes: _creditNoteRef(creditNote),
              ex: txn,
            );
          }
          if (total - applied > _eps) {
            await _insertCredit(txn, creditNote, total - applied);
          }
          break;
        case CreditSettlement.customerCredit:
          await _insertCredit(txn, creditNote, total);
          break;
        case CreditSettlement.refund:
          await _insertCredit(txn, creditNote, total);
          if (immediateRefund != null && immediateRefund.amount > _eps) {
            await recordRefund(
              creditNote: creditNote,
              amount: immediateRefund.amount,
              method: immediateRefund.method,
              date: immediateRefund.date,
              notes: immediateRefund.notes,
              ex: txn,
            );
          }
          break;
        case null:
          break;
      }
    });

    AppLogger.d(
        _tag, 'Credit note ${creditNote.invoiceNumber} (${settlement?.key})');
  }

  // ─────────────────────────────────────────────────────────────────────
  // Debit note — supplementary charge. No stock, no settlement; it just adds
  // to what the customer owes (surfaced via the ledger / previous balance).
  // ─────────────────────────────────────────────────────────────────────
  static Future<void> createDebitNote({
    required Invoice debitNote,
    Invoice? originalInvoice,
    bool replaceDraft = false,
  }) async {
    assert(debitNote.type == 'Debit Note');
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      if (replaceDraft) await _deleteDraftRow(txn, debitNote.id);
      await txn.insert('invoices', _invoiceRow(debitNote));
      for (final item in debitNote.items) {
        await txn.insert('invoice_items', _itemRow(item, debitNote.id));
      }
      await InvoiceTotalService.store(txn, invoiceId: debitNote.id);
    });
    AppLogger.d(_tag, 'Debit note ${debitNote.invoiceNumber} created');
  }

  // ─────────────────────────────────────────────────────────────────────
  // Refund against a credit note. Also serves "convert customer credit to a
  // refund" — both consume the credit note's unused credit and pay out.
  // [ex]: the caller's open transaction.
  // ─────────────────────────────────────────────────────────────────────
  static Future<Refund> recordRefund({
    required Invoice creditNote,
    required double amount,
    required DateTime date,
    String? method,
    String? notes,
    DatabaseExecutor? ex,
  }) async {
    if (amount <= _eps) {
      throw ArgumentError.value(amount, 'amount', 'must be positive');
    }
    late Refund saved;

    Future<void> save(DatabaseExecutor txn) async {
      final creditRows = await txn.query('customer_credits',
          where: 'source_id = ?',
          whereArgs: [creditNote.id],
          orderBy: 'created_at ASC, rowid ASC');
      final remaining = creditRows.fold<double>(
          0.0, (s, r) => s + _free(r));
      if (amount > remaining + _eps) {
        throw StateError(
            'Refund $amount exceeds available credit $remaining for credit note ${creditNote.id}');
      }

      await _consume(txn, creditRows, amount);

      final existing = await txn.rawQuery(
        'SELECT receipt_number FROM refunds WHERE credit_note_id = ?',
        [creditNote.id],
      );
      final receiptNumber = PaymentReceiptNumbers.nextReceiptNumber(
        invoiceId: creditNote.id,
        existingReceiptNumbers:
            existing.map((r) => r['receipt_number'] as String?),
      );

      final taxAmount = creditNote.total > _eps
          ? amount * (creditNote.tax / creditNote.total)
          : 0.0;

      saved = Refund(
        id: _uuid.v4(),
        creditNoteId: creditNote.id,
        creditNoteNumber: creditNote.invoiceNumber ?? creditNote.id,
        receiptNumber: receiptNumber,
        amount: amount,
        taxAmount: taxAmount,
        refundMethod: method,
        dateRefunded: date,
        notes: notes,
      );
      await txn.insert('refunds', saved.toMap());
    }

    await (ex != null
        ? save(ex)
        : (await _dbHelper.database).transaction(save));

    AppLogger.d(_tag, 'Refund ${saved.receiptNumber} — $amount');
    return saved;
  }

  /// Customer parked a credit but now wants cash. Identical mechanics to
  /// [recordRefund]; kept as its own name for call-site clarity.
  static Future<Refund> convertCreditToRefund({
    required Invoice creditNote,
    required double amount,
    required DateTime date,
    String? method,
    String? notes,
  }) =>
      recordRefund(
        creditNote: creditNote,
        amount: amount,
        date: date,
        method: method,
        notes: notes,
      );

  // ─────────────────────────────────────────────────────────────────────
  // Apply a customer's stored credit against a new invoice. Consumes only
  // what credit is actually available (FIFO) and records a matching payment
  // on the invoice for that consumed amount.
  // ─────────────────────────────────────────────────────────────────────
  static Future<double> applyCustomerCreditToInvoice({
    required Invoice invoice,
    required double amount,
  }) async {
    if (amount <= _eps) return 0.0;
    final db = await _dbHelper.database;
    double consumed = 0.0;

    await db.transaction((txn) async {
      final rows = await txn.query(
        'customer_credits',
        where:
            '${_customerWhere(invoice.customer.id, invoice.customer.name)} AND currency_code = ? AND $_liveSource',
        whereArgs: [
          ..._customerArgs(invoice.customer.id, invoice.customer.name),
          invoice.currencyCode,
        ],
        orderBy: 'created_at ASC, rowid ASC',
      );
      consumed = await _consume(txn, rows, amount);
      if (consumed > _eps) {
        await PaymentService.addPayment(
          invoice: invoice,
          amountPaid: consumed,
          datePaid: invoice.date,
          paymentMethod: 'Customer Credit',
          notes: 'Applied from credit note(s)',
          ex: txn,
        );
      }
    });
    return consumed;
  }

  // ─────────────────────────────────────────────────────────────────────
  // Void a credit note (admin). Reverses stock and settlement, then
  // soft-deletes. Blocked once any of its credit was spent on an invoice or
  // refunded.
  // ─────────────────────────────────────────────────────────────────────
  static Future<void> voidCreditNote(String creditNoteId) async {
    final db = await _dbHelper.database;
    final cn = await InvoiceService.getInvoiceById(creditNoteId);
    if (cn == null) throw StateError('Credit note $creditNoteId not found');
    // A draft never settled or restocked — nothing to reverse.
    if (cn.isDraft) {
      await db.update('invoices', {'deleted_at': DateTime.now().toIso8601String()},
          where: 'id = ?', whereArgs: [creditNoteId]);
      return;
    }

    final credits = await db.query('customer_credits',
        where: 'source_id = ?', whereArgs: [creditNoteId]);
    final applied = credits.fold<double>(
        0.0, (s, r) => s + (r['applied_amount'] as num).toDouble());
    final refunded = ((await db.rawQuery(
      'SELECT COALESCE(SUM(amount), 0.0) AS t FROM refunds WHERE credit_note_id = ?',
      [creditNoteId],
    ))
            .first['t'] as num)
        .toDouble();
    if (applied - refunded > _eps) {
      throw StateError(
          'Cannot void: some of this credit note has already been applied to an invoice');
    }
    // Paid-out cash can't be un-recorded — void would erase the refund rows.
    if (refunded > _eps) {
      throw StateError(
          'Cannot void: a refund was already paid against this credit note');
    }

    await db.transaction((txn) async {
      await _restock(txn, cn, direction: -1);
      await txn.delete('refunds',
          where: 'credit_note_id = ?', whereArgs: [creditNoteId]);
      await txn.delete('customer_credits',
          where: 'source_id = ?', whereArgs: [creditNoteId]);
      if (cn.creditSettlement == CreditSettlement.reduceInvoice &&
          cn.originalInvoiceId != null) {
        await txn.delete(
          'invoice_payments',
          where:
              "invoice_id = ? AND payment_method = 'Credit Note' AND notes = ?",
          whereArgs: [cn.originalInvoiceId, _creditNoteRef(cn)],
        );
      }
      await txn.update(
        'invoices',
        {'deleted_at': DateTime.now().toIso8601String()},
        where: 'id = ?',
        whereArgs: [creditNoteId],
      );
    });
    AppLogger.d(_tag, 'Credit note ${cn.invoiceNumber} voided');
  }

  // ─────────────────────────────────────────────────────────────────────
  // Reads
  // ─────────────────────────────────────────────────────────────────────

  /// Credit / debit notes raised against [invoiceId], oldest first.
  static Future<List<Invoice>> getNotesForInvoice(String invoiceId) async {
    final db = await _dbHelper.database;
    final rows = await db.query(
      'invoices',
      columns: ['id'],
      where:
          "original_invoice_id = ? AND type IN ('Credit Note', 'Debit Note') AND deleted_at IS NULL",
      whereArgs: [invoiceId],
      orderBy: 'date ASC, rowid ASC',
    );
    final out = <Invoice>[];
    for (final r in rows) {
      final inv = await InvoiceService.getInvoiceById(r['id'] as String);
      if (inv != null) out.add(inv);
    }
    return out;
  }

  /// [getNotesForInvoice] for a page of invoices: one lookup query, then full
  /// loads only for the invoices that actually have notes.
  static Future<Map<String, List<Invoice>>> getNotesForInvoices(
      List<String> invoiceIds) async {
    if (invoiceIds.isEmpty) return {};
    final db = await _dbHelper.database;
    final rows = await db.query(
      'invoices',
      columns: ['id', 'original_invoice_id'],
      where: "original_invoice_id IN (${List.filled(invoiceIds.length, '?').join(',')}) "
          "AND type IN ('Credit Note', 'Debit Note') AND deleted_at IS NULL "
          "AND is_draft = 0",
      whereArgs: invoiceIds,
      orderBy: 'date ASC, rowid ASC',
    );
    final out = <String, List<Invoice>>{};
    for (final r in rows) {
      final inv = await InvoiceService.getInvoiceById(r['id'] as String);
      if (inv != null) {
        (out[r['original_invoice_id'] as String] ??= []).add(inv);
      }
    }
    return out;
  }

  /// Cumulative returned quantity per product across every credit note raised
  /// against [originalInvoiceId] — caps how much more a line can be returned.
  /// Like [getReturnedQtyByLine], keyed `productId|batchId` (batch empty for
  /// lines without one) — credit-note prefill per batch line.
  static Future<Map<String, double>> getReturnedQtyByBatch(
      String originalInvoiceId,
      {DatabaseExecutor? ex}) async {
    final db = ex ?? await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT ii.product_id AS pid, ii.batch_id AS bid,
             COALESCE(SUM(ii.quantity), 0.0) AS q
      FROM invoice_items ii
      JOIN invoices i ON i.id = ii.invoice_id
      WHERE i.original_invoice_id = ?
        AND i.type = 'Credit Note'
        AND i.deleted_at IS NULL
        AND i.is_draft = 0
      GROUP BY ii.product_id, ii.batch_id
    ''', [originalInvoiceId]);
    return {
      for (final r in rows)
        '${r['pid'] ?? ''}|${r['bid'] ?? ''}': (r['q'] as num).toDouble()
    };
  }

  static Future<Map<String, double>> getReturnedQtyByLine(
      String originalInvoiceId) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT ii.product_id AS pid, COALESCE(SUM(ii.quantity), 0.0) AS q
      FROM invoice_items ii
      JOIN invoices i ON i.id = ii.invoice_id
      WHERE i.original_invoice_id = ?
        AND i.type = 'Credit Note'
        AND i.deleted_at IS NULL
        AND i.is_draft = 0
      GROUP BY ii.product_id
    ''', [originalInvoiceId]);
    return {
      for (final r in rows)
        (r['pid'] as String? ?? ''): (r['q'] as num).toDouble()
    };
  }

  static Future<double> getRemainingCustomerCredit({
    required String customerId,
    String? customerName,
    required String currencyCode,
  }) async {
    if (customerId.trim().isEmpty &&
        (customerName == null || customerName.trim().isEmpty)) {
      return 0.0;
    }
    final db = await _dbHelper.database;
    final r = await db.rawQuery(
      'SELECT COALESCE(SUM(amount - applied_amount), 0.0) AS c '
      'FROM customer_credits '
      'WHERE ${_customerWhere(customerId, customerName ?? '')} AND currency_code = ? AND $_liveSource',
      [..._customerArgs(customerId, customerName ?? ''), currencyCode],
    );
    return (r.first['c'] as num).toDouble();
  }

  /// Open credit broken down by the credit note it came from, oldest first —
  /// the order [applyCustomerCreditToInvoice] draws it down in.
  static Future<List<CustomerCreditSource>> getCustomerCreditSources({
    required String customerId,
    String? customerName,
    required String currencyCode,
  }) async {
    if (customerId.trim().isEmpty &&
        (customerName == null || customerName.trim().isEmpty)) {
      return [];
    }
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      'SELECT amount - applied_amount AS remaining, source_id, '
      '(SELECT invoice_number FROM invoices WHERE id = source_id) AS note_number, '
      '(SELECT original_invoice_number FROM invoices WHERE id = source_id) AS against_number '
      'FROM customer_credits '
      'WHERE ${_customerWhere(customerId, customerName ?? '')} AND currency_code = ? '
      'AND $_liveSource AND amount - applied_amount > ? '
      'ORDER BY created_at ASC, rowid ASC',
      [..._customerArgs(customerId, customerName ?? ''), currencyCode, _eps],
    );
    return [
      for (final r in rows)
        (
          noteNumber: (r['note_number'] ?? r['source_id']) as String,
          againstNumber: r['against_number'] as String?,
          remaining: (r['remaining'] as num).toDouble(),
        )
    ];
  }

  /// 'Invoice' / 'Receipt' / … for [id], trashed rows included (a note keeps
  /// its label even if its document was trashed later).
  static Future<String?> getDocumentType(String id) async {
    final db = await _dbHelper.database;
    final rows = await db.query('invoices',
        columns: ['type'], where: 'id = ?', whereArgs: [id], limit: 1);
    return rows.isEmpty ? null : rows.first['type'] as String?;
  }

  static Future<List<Refund>> getRefundsForCreditNote(
      String creditNoteId) async {
    final db = await _dbHelper.database;
    final rows = await db.query('refunds',
        where: 'credit_note_id = ?',
        whereArgs: [creditNoteId],
        orderBy: 'date_refunded ASC, rowid ASC');
    return rows.map(Refund.fromMap).toList();
  }

  // ─────────────────────────────────────────────────────────────────────
  // Internals
  // ─────────────────────────────────────────────────────────────────────

  // Credit from a trashed (voided) note is never spendable.
  static const _liveSource =
      'source_id NOT IN (SELECT id FROM invoices WHERE deleted_at IS NOT NULL)';

  static Future<void> _deleteDraftRow(DatabaseExecutor txn, String id) async {
    await txn.delete('invoice_items', where: 'invoice_id = ?', whereArgs: [id]);
    await txn.delete('invoices', where: 'id = ? AND is_draft = 1', whereArgs: [id]);
  }

  static String _creditNoteRef(Invoice cn) =>
      'Credit Note ${cn.invoiceNumber ?? cn.id}';

  static double _free(Map<String, Object?> row) =>
      (row['amount'] as num).toDouble() -
      (row['applied_amount'] as num).toDouble();

  /// Draw [amount] from [creditRows] (already ordered), bumping applied_amount.
  /// Returns the amount actually consumed (may be less if rows run dry).
  static Future<double> _consume(
    DatabaseExecutor txn,
    List<Map<String, Object?>> creditRows,
    double amount,
  ) async {
    var left = amount;
    for (final r in creditRows) {
      if (left <= _eps) break;
      final free = _free(r);
      if (free <= _eps) continue;
      final take = math.min(free, left);
      await txn.update(
        'customer_credits',
        {'applied_amount': (r['applied_amount'] as num).toDouble() + take},
        where: 'id = ?',
        whereArgs: [r['id']],
      );
      left -= take;
    }
    return amount - left;
  }

  static Future<void> _insertCredit(
      DatabaseExecutor db, Invoice cn, double amount) async {
    final credit = CustomerCredit(
      id: _uuid.v4(),
      customerId: cn.customer.id.trim().isEmpty ? null : cn.customer.id.trim(),
      customerName: cn.customer.name,
      currencyCode: cn.currencyCode,
      sourceType: 'credit_note',
      sourceId: cn.id,
      amount: amount,
      createdAt: cn.date,
    );
    await db.insert('customer_credits', credit.toMap());
  }

  // The form's "Left" is read when it opens; another credit note for the same
  // invoice may have been saved since. Per product, and per batch when the
  // invoice sold from batches and the line names one.
  static Future<void> _checkQtyLeft(DatabaseExecutor txn, Invoice cn) async {
    final originalId = cn.originalInvoiceId;
    if (originalId == null) return;
    final soldRows = await txn.query('invoice_items',
        columns: ['product_id', 'batch_id', 'quantity'],
        where: 'invoice_id = ?', whereArgs: [originalId]);
    if (soldRows.isEmpty) return; // the invoice was deleted for good
    final left = <String, double>{}; // by product, and by 'product|batch'
    final batchSold = <String>{};
    void add(String key, double qty) => left[key] = (left[key] ?? 0) + qty;
    for (final r in soldRows) {
      final pid = r['product_id'] as String? ?? '';
      if (r['batch_id'] != null) batchSold.add(pid);
      add(pid, (r['quantity'] as num).toDouble());
      add('$pid|${r['batch_id'] ?? ''}', (r['quantity'] as num).toDouble());
    }
    (await getReturnedQtyByBatch(originalId, ex: txn)).forEach((key, qty) {
      add(key, -qty);
      add(key.substring(0, key.lastIndexOf('|')), -qty);
    });
    for (final i in cn.items) {
      final pid = i.product.id;
      final keys = [
        pid,
        if (i.batchId != null && batchSold.contains(pid)) '$pid|${i.batchId}'
      ];
      final free = keys.map((k) => left[k] ?? 0).reduce(math.min);
      if (i.quantity > free + _eps) {
        throw ReturnExceedsLeftException(
            i.product.name, stockQty(math.max(0, free)).toDouble());
      }
      for (final k in keys) {
        add(k, -i.quantity);
      }
    }
  }

  /// Add ([direction] 1) or remove ([direction] -1) returned quantity from
  /// sellable stock for every restocked line. Skips unlimited-stock products.
  /// Batch-wise stock (BatchStockPlan.md P5): into / out of the line's batch
  /// (the one it was sold from), else the product's default batch — where a
  /// pre-batch sale's stock went; ledger row per move.
  static Future<void> _restock(DatabaseExecutor txn, Invoice cn,
      {required int direction}) async {
    for (final item in cn.items) {
      if (!item.restocked) continue;
      final p = await ProductService.getProductById(item.product.id, ex: txn);
      if (p == null || p.unlimitedStock) continue;
      if (await BatchService.tracksProduct(p.id, ex: txn)) {
        await BatchService.reconcileProduct(p.id, ex: txn);
        final batch = await BatchService.pickForReturn(p.id, batchId: item.batchId, ex: txn);
        await BatchService.moveForSale(batch.id, direction * stockQty(item.quantity),
            invoiceId: cn.id, date: direction > 0 ? cn.date : DateTime.now(),
            notes: direction > 0 ? 'credit note' : 'credit note void', ex: txn);
        continue;
      }
      await ProductService.updateProductStock(
          p.id, stockQty(p.stock + direction * stockQty(item.quantity)), ex: txn);
    }
  }

  static String _customerWhere(String id, String name) =>
      id.trim().isNotEmpty
          ? 'customer_id = ?'
          : "(customer_id IS NULL OR customer_id = '') AND customer_name = ?";

  static List<Object?> _customerArgs(String id, String name) =>
      id.trim().isNotEmpty ? [id.trim()] : [name.trim()];

  static Map<String, Object?> _invoiceRow(Invoice inv) => {
        'id': inv.id,
        'invoice_number': inv.invoiceNumber,
        'customer_id': inv.customer.id,
        'customer_name': inv.customer.name,
        'customer_email': inv.customer.email,
        'customer_phone': inv.customer.phone,
        'customer_address': inv.customer.address,
        'customer_gstin': inv.customer.gstin,
        'customer_business_name': inv.customer.businessName,
        'customer_shipping_same_as_billing':
            inv.customer.shippingSameAsBilling ? 1 : 0,
        'customer_shipping_name': inv.customer.shippingName,
        'customer_shipping_phone': inv.customer.shippingPhone,
        'customer_shipping_address': inv.customer.shippingAddress,
        'customer_dob': inv.customer.dob,
        'customer_age': inv.customer.ageOn(inv.date),
        'customer_gender': inv.customer.gender,
        'customer_custom_fields':
            CustomFieldValue.listToJson(inv.customer.customFields),
        'date': inv.date.toIso8601String(),
        'notes': inv.notes,
        'private_notes': inv.privateNotes,
        'tax_rate': inv.taxRate,
        'type': inv.type,
        'invoice_title': inv.invoiceTitle,
        'currency_code': inv.currencyCode,
        'currency_symbol': inv.currencySymbol,
        'tax_mode': inv.taxMode.key,
        'is_interstate': inv.isInterState ? 1 : 0,
        'place_of_supply': inv.placeOfSupply,
        'reverse_charge': inv.reverseCharge ? 1 : 0,
        'upi_id': inv.upiId,
        'bank_account_id': inv.bankAccountId,
        'due_date': inv.dueDate?.toIso8601String(),
        'quantity_label': inv.quantityLabel,
        'additional_costs': AdditionalCost.listToJson(inv.additionalCosts),
        'invoice_discount_type': inv.invoiceDiscountType.key,
        'invoice_discount_value': inv.invoiceDiscountValue,
        'hide_invoice_number': inv.hideInvoiceNumber ? 1 : 0,
        'custom_invoice_number': inv.customInvoiceNumber,
        'custom_fields': CustomFieldValue.listToJson(inv.customFields),
        'original_invoice_id': inv.originalInvoiceId,
        'original_invoice_number': inv.originalInvoiceNumber,
        'original_invoice_date': inv.originalInvoiceDate?.toIso8601String(),
        'return_reason': inv.returnReason,
        'credit_settlement': inv.creditSettlement?.key,
      };

  static Map<String, Object?> _itemRow(InvoiceItem item, String invoiceId) => {
        'id': item.id,
        'invoice_id': invoiceId,
        'product_id': item.product.id,
        'product_name': item.product.name,
        'product_description': item.product.description,
        'product_price': item.product.price,
        'product_tax_rate': item.product.tax_rate,
        'product_price_includes_tax': item.product.priceIncludesTax ? 1 : 0,
        'product_hsn_code': item.product.hsncode,
        'product_uqc': item.product.uqc,
        'product_gst_category': item.product.gstCategory,
        'quantity': item.quantity,
        'discount': item.discount,
        'discount_per_unit': item.discountPerUnit ? 1 : 0,
        'discount_is_percent': item.discountIsPercent ? 1 : 0,
        'unit_price': item.unitPrice,
        'extra_cost': item.extraCost,
        'is_product_saved': item.isProductSaved ? 1 : 0,
        'product_type': item.product.type,
        'product_purchase_price': item.product.purchasePrice,
        'product_alias_name': item.product.aliasName,
        'product_unit': item.product.unit,
        'unit': item.unit,
        'description': item.description,
        'line_metadata': item.metadata == null
            ? null
            : jsonEncode(item.metadata!.toMap()),
        'restocked': item.restocked ? 1 : 0,
        'batch_id': item.batchId,
      };
}
