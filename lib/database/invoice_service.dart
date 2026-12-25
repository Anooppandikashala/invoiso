import 'dart:convert';

import 'package:sqflite/sqflite.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/invoice_attachment_service.dart';
import 'package:invoiso/database/invoice_item_service.dart';
import 'package:invoiso/database/settings_service.dart';
import 'package:invoiso/domain/invoice_calculator.dart';
import 'package:invoiso/domain/invoice_totals_calculator.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/custom_field_value.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/invoice_list_filter.dart';
import 'package:invoiso/models/invoice_payment.dart';
import 'package:invoiso/utils/app_date.dart';
import 'package:invoiso/utils/app_logger.dart';
import 'database_helper.dart';
import 'payment_service.dart';

const _tag = 'InvoiceService';

class InvoiceService {
  static final dbHelper = DatabaseHelper();

  // M5 — stock movement inside the invoice transaction. Quantities are
  // aggregated per product first (the same product can appear on several
  // lines), then each tracked product is read and written through [txn]
  // only. A deduction that would take a tracked product below zero throws
  // [StateError], which rolls the whole transaction — invoice, items and
  // stock — back. Products with no catalogue row (custom lines) and
  // unlimited-stock products are untouched.
  static Map<String, int> _stockQuantities(
      Iterable<({String productId, double quantity})> lines) {
    final quantities = <String, int>{};
    for (final line in lines) {
      quantities[line.productId] =
          (quantities[line.productId] ?? 0) + line.quantity.round();
    }
    return quantities;
  }

  // Floor check first, on the aggregated quantity per product, so a
  // refused sale moves nothing. For a batch-tracked product the floor is
  // the product total (the sum of its batches, reconciled first): one
  // picked batch may still go negative when the total covers the sale,
  // which is upstream's batch behaviour.
  static Future<void> _checkStockFloorTxn(
      Transaction txn, Map<String, int> quantities) async {
    for (final entry in quantities.entries) {
      final product =
          await ProductService.getProductByIdTxn(txn, entry.key);
      if (product == null || product.unlimitedStock) continue;
      if (await BatchService.tracksProduct(product.id, ex: txn)) {
        await BatchService.reconcileProduct(product.id, ex: txn);
      }
      final current =
          await ProductService.getProductByIdTxn(txn, entry.key);
      final available = current?.stock ?? product.stock;
      if (available - entry.value < 0) {
        throw StateError(
          'Not enough stock for ${product.name}: '
          '$available available, ${entry.value} needed.',
        );
      }
    }
  }

  static Future<void> _deductStockTxn(Transaction txn, Invoice invoice,
      {Map<String, String?> savedBatch = const {},
      Set<String?> preBatchProducts = const {}}) async {
    await _checkStockFloorTxn(
      txn,
      _stockQuantities(invoice.items.map((item) => (
            productId: item.product.id,
            quantity: item.quantity,
          ))),
    );
    for (var item in invoice.items) {
      final product =
          await ProductService.getProductByIdTxn(txn, item.product.id);
      if (product == null || product.unlimitedStock) continue;
      if (await BatchService.tracksProduct(product.id, ex: txn)) {
        await _takeFromBatch(invoice, item,
            savedBatchId: savedBatch[item.id],
            preBatch:
                item.batchId == null && preBatchProducts.contains(product.id),
            ex: txn);
      } else {
        await ProductService.updateProductStockTxn(
            txn, product.id, product.stock - item.quantity.round());
      }
    }
  }

  static Future<void> _restoreStockTxn(Transaction txn, Invoice invoice,
      List<Map<String, Object?>> oldItems) async {
    for (var oldItem in oldItems) {
      final productId = oldItem['product_id'] as String?;
      if (productId == null) continue;
      final product = await ProductService.getProductByIdTxn(txn, productId);
      if (product == null || product.unlimitedStock) continue;
      final rawQty = oldItem['quantity'];
      final oldQty = rawQty is int ? rawQty : (rawQty as double).round();
      if (await BatchService.tracksProduct(product.id, ex: txn)) {
        await BatchService.reconcileProduct(product.id, ex: txn);
        final batch = await BatchService.pickForReturn(product.id,
            batchId: oldItem['batch_id'] as String?, ex: txn);
        await BatchService.moveForSale(batch.id, oldQty,
            invoiceId: invoice.id,
            date: invoice.date,
            notes: 'invoice update reversal',
            ex: txn);
      } else {
        await ProductService.updateProductStockTxn(
            txn, product.id, product.stock + oldQty);
      }
    }
  }

  // ─────────────────────────────────────────────
  // Insert Invoice + Items + Stock Deduction (transactional)
  //
  // M4: the authoritative invoice number is allocated inside the
  // transaction (see generateNextInvoiceNumberTxn) and written back onto
  // the passed [invoice] — callers must use invoice.invoiceNumber after
  // this returns instead of re-reading the row for it.
  static Future<void> insertInvoice(Invoice invoice) async {
    final db = await dbHelper.database;
    String? assignedNumber;
    await db.transaction((txn) async {
      // M4: the number is allocated from this transaction — the number the
      // UI pre-generated is display-only and is NOT saved. Drafts stay
      // unnumbered until finalized (see _updateInvoice): a draft keeps
      // whatever number it was given, normally null.
      assignedNumber = invoice.isDraft
          ? invoice.invoiceNumber
          : await allocateNumberForInsertTxn(txn, invoice);
      await txn.insert('invoices', {
        'id': invoice.id,
        'invoice_number': assignedNumber,
        'customer_id': invoice.customer.id,
        'customer_name': invoice.customer.name,
        'customer_email': invoice.customer.email,
        'customer_phone': invoice.customer.phone,
        'customer_address': invoice.customer.address,
        'customer_gstin': invoice.customer.gstin,
        'customer_business_name': invoice.customer.businessName,
        'customer_shipping_same_as_billing':
            invoice.customer.shippingSameAsBilling ? 1 : 0,
        'customer_shipping_name': invoice.customer.shippingName,
        'customer_shipping_phone': invoice.customer.shippingPhone,
        'customer_shipping_address': invoice.customer.shippingAddress,
        'customer_dob': invoice.customer.dob,
        'customer_age': invoice.customer.ageOn(invoice.date),
        'customer_gender': invoice.customer.gender,
        'customer_custom_fields':
            CustomFieldValue.listToJson(invoice.customer.customFields),
        'date': invoice.date.toIso8601String(),
        'notes': invoice.notes,
        'private_notes': invoice.privateNotes,
        'tax_rate': invoice.taxRate,
        'type': invoice.type,
        'invoice_title': invoice.invoiceTitle,
        'currency_code': invoice.currencyCode,
        'currency_symbol': invoice.currencySymbol,
        'tax_mode': invoice.taxMode.key,
        'is_interstate': invoice.isInterState ? 1 : 0,
        'place_of_supply': invoice.placeOfSupply,
        'reverse_charge': invoice.reverseCharge ? 1 : 0,
        'upi_id': invoice.upiId,
        'payment_qr_id': invoice.paymentQrId,
        'bank_account_id': invoice.bankAccountId,
        'due_date': invoice.dueDate?.toIso8601String(),
        'quantity_label': invoice.quantityLabel,
        'additional_costs': AdditionalCost.listToJson(invoice.additionalCosts),
        'invoice_discount_type': invoice.invoiceDiscountType.key,
        'invoice_discount_value': invoice.invoiceDiscountValue,
        'hide_invoice_number': invoice.hideInvoiceNumber ? 1 : 0,
        'custom_invoice_number': invoice.customInvoiceNumber,
        'custom_fields': CustomFieldValue.listToJson(invoice.customFields),
        'original_invoice_id': invoice.originalInvoiceId,
        'original_invoice_number': invoice.originalInvoiceNumber,
        'original_invoice_date': invoice.originalInvoiceDate?.toIso8601String(),
        'return_reason': invoice.returnReason,
        'credit_settlement': invoice.creditSettlement?.key,
        'status': invoice.status,
        'converted_to_invoice_id': invoice.convertedToInvoiceId,
        'converted_from_invoice_id': invoice.convertedFromInvoiceId,
        'is_draft': invoice.isDraft ? 1 : 0,
      });

      for (var item in invoice.items) {
        await txn.insert('invoice_items', {
          'id': item.id,
          'invoice_id': invoice.id,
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
        });
      }

      // Quotation→invoice conversion: stamp the source quotation in the same
      // transaction so the link can't be half-written.
      if (invoice.convertedFromInvoiceId != null) {
        await txn.update(
          'invoices',
          {'status': 'converted', 'converted_to_invoice_id': invoice.id},
          where: 'id = ?',
          whereArgs: [invoice.convertedFromInvoiceId],
        );
      }

      // M5: stock deduction in the same transaction as the invoice write,
      // so a failure anywhere rolls both back. Quotations are estimates,
      // not completed sales — stock is only deducted once a quotation is
      // converted to a real Invoice (a fresh insertInvoice call with
      // type == 'Invoice' at conversion time). Drafts aren't a committed
      // sale yet either — stock moves when the draft is finalized.
      // Delivery notes never move stock: from an invoice it's already out,
      // and a standalone one deducts when converted to an invoice.
      if (invoice.type != 'Quotation' &&
          invoice.type != 'Delivery Note' &&
          !invoice.isDraft) {
        await _deductStockTxn(txn, invoice);
      }
    });

    // M4: write the assigned number back onto the passed invoice (see the
    // method doc) — it is the number actually stored.
    invoice.invoiceNumber = assignedNumber;
  }

  // Batch-wise stock (BatchStockPlan.md P4): the sale leaves the line's
  // batch, or the earliest-expiry batch with stock when none was picked
  // (conversions, clones). A batch other than the line's saved one
  // ([savedBatchId]) is stamped on the line with its printed snapshot.
  // [preBatch]: an edited line of a sale from before batch mode, still with
  // no batch → its default batch (where its stock went back), unstamped,
  // so a re-save moves nothing between batches.
  static Future<void> _takeFromBatch(Invoice invoice, InvoiceItem item,
      {String? savedBatchId, bool preBatch = false, DatabaseExecutor? ex}) async {
    final productId = item.product.id;
    await BatchService.reconcileProduct(productId, ex: ex);
    final batch = preBatch
        ? await BatchService.defaultBatch(productId, ex: ex)
        : await BatchService.pickForSale(productId,
            preferredBatchId: item.batchId, ex: ex);
    await BatchService.moveForSale(batch.id, -item.quantity.round(),
        invoiceId: invoice.id, date: invoice.date, ex: ex);
    if (preBatch || batch.id == savedBatchId) return;
    item.batchId = batch.id;
    item.metadata = batch.snapshotOn(item.metadata);
    final db = ex ?? await dbHelper.database;
    await db.update('invoice_items',
        {'batch_id': batch.id, 'line_metadata': jsonEncode(item.metadata!.toMap())},
        where: 'id = ?', whereArgs: [item.id]);
  }

  static Future<void> updateInvoice(Invoice invoice) async {
    final db = await dbHelper.database;

    // A final credit / debit note settled its stock and credit when created,
    // and a declined (void) sale already had its stock decided — re-saving
    // either would run sale stock maths on it. Drafts stay editable.
    final locked = (await db.query('invoices',
            columns: ['id'],
            where: "id = ? AND ((type IN ('Credit Note', 'Debit Note') "
                'AND is_draft = 0) '
                "OR (type IN ('Invoice', 'Receipt') AND status = 'declined') "
                // Delivered / cancelled / invoiced delivery notes are final.
                "OR (type = 'Delivery Note' AND is_draft = 0 AND status IS NOT NULL))",
            whereArgs: [invoice.id]))
        .isNotEmpty;
    if (locked) {
      throw StateError('${invoice.id} is final or void and can\'t be edited');
    }

    // Never let an edit drop the total below what's already been paid.
    final paid = await PaymentService.getTotalPaidForInvoice(invoice.id);
    if (paid - invoice.total > InvoiceCalculator.moneyEpsilon) {
      throw StateError(
          'Invoice total ${invoice.total} is below amount paid $paid');
    }

    // Credit notes were priced and restocked against the saved invoice —
    // once it has any, its customer, lines and total can't change.
    final hasCreditNotes = (await db.rawQuery(
      "SELECT 1 FROM invoices WHERE original_invoice_id = ? "
      "AND type = 'Credit Note' AND deleted_at IS NULL AND is_draft = 0 LIMIT 1",
      [invoice.id],
    ))
        .isNotEmpty;
    if (hasCreditNotes) {
      final saved = await getInvoiceById(invoice.id);
      String lines(Invoice i) => (i.items
              .map((l) => '${l.product.id}|${l.quantity}|${l.effectivePrice}|'
                  '${l.discount}|${l.discountPerUnit}|${l.discountIsPercent}|${l.batchId}')
              .toList()
            ..sort())
          .join(';');
      if (saved != null &&
          (saved.customer.id != invoice.customer.id ||
              lines(saved) != lines(invoice) ||
              (saved.total - invoice.total).abs() >
                  InvoiceCalculator.moneyEpsilon)) {
        throw StateError(
            'Invoice ${invoice.id} has credit notes: customer, items and total are locked');
      }
    }

    // Fetch existing items before transaction (to restore stock)
    final oldItems = await db.query(
      'invoice_items',
      where: 'invoice_id = ?',
      whereArgs: [invoice.id],
    );
    final oldInvoiceRow = await db.query('invoices',
        columns: ['is_draft'], where: 'id = ?', whereArgs: [invoice.id]);
    final oldWasDraft =
        oldInvoiceRow.isNotEmpty && (oldInvoiceRow.first['is_draft'] as int? ?? 0) == 1;

    // M4: like insertInvoice, the number actually stored is written back
    // onto the passed invoice below.
    String? assignedNumber;
    await db.transaction((txn) async {
      // M4: a duplicate custom number is rejected (readable error), and a
      // draft being finalized gets its fresh number allocated from this
      // transaction — the same race as insert. Any other edit keeps the
      // number the row already has.
      await checkCustomNumberUniqueTxn(
        txn,
        type: invoice.type,
        customNumber: invoice.customInvoiceNumber,
        excludeId: invoice.id,
      );
      assignedNumber = (oldWasDraft && !invoice.isDraft)
          ? await generateNextInvoiceNumberTxn(txn, invoice.type)
          : invoice.invoiceNumber;
      // 1. Update the main invoice row
      await txn.update(
        'invoices',
        {
          'customer_id': invoice.customer.id,
          'customer_name': invoice.customer.name,
          'customer_email': invoice.customer.email,
          'customer_phone': invoice.customer.phone,
          'customer_address': invoice.customer.address,
          'customer_gstin': invoice.customer.gstin,
          'customer_business_name': invoice.customer.businessName,
          'customer_shipping_same_as_billing':
              invoice.customer.shippingSameAsBilling ? 1 : 0,
          'customer_shipping_name': invoice.customer.shippingName,
          'customer_shipping_phone': invoice.customer.shippingPhone,
          'customer_shipping_address': invoice.customer.shippingAddress,
          'customer_dob': invoice.customer.dob,
          'customer_age': invoice.customer.ageOn(invoice.date),
          'customer_gender': invoice.customer.gender,
          'customer_custom_fields':
              CustomFieldValue.listToJson(invoice.customer.customFields),
          'date': invoice.date.toIso8601String(),
          'notes': invoice.notes,
          'private_notes': invoice.privateNotes,
          'tax_rate': invoice.taxRate,
          'type': invoice.type,
          'invoice_title': invoice.invoiceTitle,
          'tax_mode': invoice.taxMode.key,
          'is_interstate': invoice.isInterState ? 1 : 0,
          'place_of_supply': invoice.placeOfSupply,
          'reverse_charge': invoice.reverseCharge ? 1 : 0,
          'upi_id': invoice.upiId,
          'payment_qr_id': invoice.paymentQrId,
          'bank_account_id': invoice.bankAccountId,
          'due_date': invoice.dueDate?.toIso8601String(),
          'quantity_label': invoice.quantityLabel,
          'additional_costs':
              AdditionalCost.listToJson(invoice.additionalCosts),
          'invoice_discount_type': invoice.invoiceDiscountType.key,
          'invoice_discount_value': invoice.invoiceDiscountValue,
          'hide_invoice_number': invoice.hideInvoiceNumber ? 1 : 0,
          'custom_invoice_number': invoice.customInvoiceNumber,
          'custom_fields': CustomFieldValue.listToJson(invoice.customFields),
          'original_invoice_id': invoice.originalInvoiceId,
          'original_invoice_number': invoice.originalInvoiceNumber,
          'original_invoice_date':
              invoice.originalInvoiceDate?.toIso8601String(),
          'return_reason': invoice.returnReason,
          'credit_settlement': invoice.creditSettlement?.key,
          'invoice_number': assignedNumber,
          'is_draft': invoice.isDraft ? 1 : 0,
        },
        where: 'id = ?',
        whereArgs: [invoice.id],
      );

      // 2. Delete old invoice items
      await txn.delete(
        'invoice_items',
        where: 'invoice_id = ?',
        whereArgs: [invoice.id],
      );

      // 3. Insert new invoice items
      for (var item in invoice.items) {
        await txn.insert('invoice_items', {
          'id': item.id,
          'invoice_id': invoice.id,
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
        });
      }

      // M5: stock restore + re-deduct in the same transaction as the
      // invoice write. Quotations never touched stock on creation, so
      // editing one doesn't touch it either. A draft never deducted, so
      // there is nothing to restore for one; finalizing a draft is the
      // point its stock gets committed for the first time. Same for
      // delivery notes: they never touched stock.
      if (invoice.type != 'Quotation' && invoice.type != 'Delivery Note') {
        if (!oldWasDraft) {
          await _restoreStockTxn(txn, invoice, oldItems);
        }
        if (!invoice.isDraft) {
          // Saved (final) lines' batches: per item id, and products whose
          // saved lines had no batch (sold before batch mode).
          final savedBatch = <String, String?>{
            if (!oldWasDraft)
              for (final r in oldItems) r['id'] as String: r['batch_id'] as String?,
          };
          final preBatchProducts = <String?>{
            if (!oldWasDraft)
              for (final r in oldItems)
                if (r['batch_id'] == null) r['product_id'] as String?,
          };
          await _deductStockTxn(txn, invoice,
              savedBatch: savedBatch, preBatchProducts: preBatchProducts);
        }
      }
    });

    // M4: write the stored number back onto the passed invoice (see
    // insertInvoice's doc) — for a finalize this is the fresh number.
    invoice.invoiceNumber = assignedNumber;
  }

  static Future<double> getPreviousBalanceDueForInvoice(Invoice invoice) async {
    if (invoice.type != 'Invoice' || invoice.customer.id.trim().isEmpty) {
      return 0.0;
    }

    return getPreviousBalanceDueForCustomer(
      customerId: invoice.customer.id,
      currencyCode: invoice.currencyCode,
      asOfDate: invoice.date,
      currentInvoiceId: invoice.id,
    );
  }

  static Future<double> getPreviousBalanceDueForCustomer({
    required String customerId,
    required String currencyCode,
    required DateTime asOfDate,
    String? currentInvoiceId,
  }) async {
    final normalizedCustomerId = customerId.trim();
    if (normalizedCustomerId.isEmpty) return 0.0;

    final db = await dbHelper.database;
    final invoiceDateKey = AppDate.dateKey(asOfDate);
    final sameDayId = currentInvoiceId?.trim();
    final dateFilter = sameDayId == null || sameDayId.isEmpty
        ? 'substr(date, 1, 10) < ?'
        : '(substr(date, 1, 10) < ? '
            'OR (substr(date, 1, 10) = ? AND id < ?))';
    final dateArgs = sameDayId == null || sameDayId.isEmpty
        ? <Object>[invoiceDateKey]
        : <Object>[invoiceDateKey, invoiceDateKey, sameDayId];

    // Debit Notes are supplementary charges — they raise what the customer owes
    // and carry the same total/payment shape as an invoice, so they fold into
    // this calculation exactly like an invoice row does.
    final invoiceWhere = 'customer_id = ? '
        "AND type IN ('Invoice', 'Debit Note') "
        'AND deleted_at IS NULL '
        'AND is_draft = 0 '
        "AND (status IS NULL OR status != 'declined') "
        'AND currency_code = ? '
        'AND $dateFilter';
    final invoiceArgs = [
      normalizedCustomerId,
      currencyCode,
      ...dateArgs,
    ];
    final invoiceRows = await db.query(
      'invoices',
      columns: [
        'id',
        'tax_rate',
        'tax_mode',
        'additional_costs',
        'invoice_discount_type',
        'invoice_discount_value',
      ],
      where: invoiceWhere,
      whereArgs: invoiceArgs,
    );

    // Unused customer credit (from credit notes) offsets the balance.
    final creditRow = await db.rawQuery(
      'SELECT COALESCE(SUM(amount - applied_amount), 0.0) AS c '
      'FROM customer_credits '
      'WHERE customer_id = ? AND currency_code = ? '
      'AND substr(created_at, 1, 10) <= ?',
      [normalizedCustomerId, currencyCode, invoiceDateKey],
    );
    final unusedCredit = (creditRow.first['c'] as num).toDouble();

    if (invoiceRows.isEmpty) return 0.0;

    // Subquery instead of one `?` per id — see Issues.md #36.
    final itemRows = await db.rawQuery(
      'SELECT invoice_id, unit_price, product_price, quantity, discount, '
      'discount_per_unit, discount_is_percent, extra_cost, product_tax_rate, product_price_includes_tax '
      'FROM invoice_items WHERE invoice_id IN '
      '(SELECT id FROM invoices WHERE $invoiceWhere) ORDER BY rowid ASC',
      invoiceArgs,
    );
    final paymentRows = await db.rawQuery(
      'SELECT invoice_id, COALESCE(SUM(amount_paid), 0.0) as paid '
      'FROM invoice_payments WHERE invoice_id IN '
      '(SELECT id FROM invoices WHERE $invoiceWhere) '
      'GROUP BY invoice_id',
      invoiceArgs,
    );

    final itemsByInvoice = <String, List<Map<String, dynamic>>>{};
    for (final row in itemRows) {
      final invoiceId = row['invoice_id'] as String;
      itemsByInvoice.putIfAbsent(invoiceId, () => []).add(row);
    }

    final paidByInvoice = <String, double>{};
    for (final row in paymentRows) {
      paidByInvoice[row['invoice_id'] as String] =
          (row['paid'] as num).toDouble();
    }

    double previousBalanceDue = 0.0;
    for (final row in invoiceRows) {
      final invoiceId = row['id'] as String;
      final rowTaxMode = TaxModeExtension.fromKey(row['tax_mode'] as String?);
      final rowTaxRate = (row['tax_rate'] as num?)?.toDouble() ?? 0.0;
      final totals = InvoiceTotalsCalculator.totals(
        lines: (itemsByInvoice[invoiceId] ?? []).map((r) =>
            InvoiceTotalsCalculator.lineFromDbRow(r,
                taxMode: rowTaxMode, globalTaxRatePercent: rowTaxRate * 100)),
        taxMode: rowTaxMode,
        globalTaxRate: rowTaxRate,
        globalTaxRateFormat: TaxRateFormat.fraction,
        additionalCosts:
            AdditionalCost.listFromJson(row['additional_costs'] as String?),
        invoiceDiscountType: InvoiceDiscountTypeExtension.fromKey(
            row['invoice_discount_type'] as String?),
        invoiceDiscountValue:
            (row['invoice_discount_value'] as num?)?.toDouble() ?? 0.0,
      );
      previousBalanceDue += InvoiceCalculator.outstanding(
        total: totals.total,
        paid: paidByInvoice[invoiceId] ?? 0.0,
      );
    }

    // Net off unused customer credit; never report a negative carried balance
    // here (a customer in overall credit shows as 0 on the invoice — the
    // signed position lives in the customer statement).
    final net = previousBalanceDue - unusedCredit;
    return net > InvoiceCalculator.moneyEpsilon ? net : 0.0;
  }

  // ─────────────────────────────────────────────
  // Fetch Invoice with Items
  static Future<Invoice?> getInvoiceById(String id) async {
    final db = await dbHelper.database;

    final invoiceData = await db.query(
      'invoices',
      where: 'id = ? AND deleted_at IS NULL',
      whereArgs: [id],
    );
    if (invoiceData.isEmpty) return null;
    final i = invoiceData.first;

    final customer = Customer.fromMap({
      'id': i['customer_id'],
      'name': i['customer_name'],
      'email': i['customer_email'],
      'phone': i['customer_phone'],
      'address': i['customer_address'],
      'gstin': i['customer_gstin'],
      'business_name': i['customer_business_name'] ?? '',
      'shipping_same_as_billing': i['customer_shipping_same_as_billing'],
      'shipping_name': i['customer_shipping_name'],
      'shipping_phone': i['customer_shipping_phone'],
      'shipping_address': i['customer_shipping_address'],
      'dob': i['customer_dob'],
      'age': i['customer_age'],
      'gender': i['customer_gender'],
      'custom_fields': i['customer_custom_fields'],
    });

    final itemRows = await db.query('invoice_items',
        where: 'invoice_id = ?', whereArgs: [id], orderBy: 'rowid ASC');
    final items = <InvoiceItem>[];

    for (var row in itemRows) {
      try {
        final product = Product.fromInvoiceItemsMap(row);
        final rawUnitPrice = row['unit_price'];
        final unitPrice = rawUnitPrice == null
            ? null
            : (rawUnitPrice is int
                ? rawUnitPrice.toDouble()
                : rawUnitPrice as double);
        final rawExtraCost = row['extra_cost'];
        final extraCost = rawExtraCost == null
            ? null
            : (rawExtraCost is int
                ? rawExtraCost.toDouble()
                : rawExtraCost as double);
        items.add(InvoiceItem(
          id: row['id'] as String?,
          product: product,
          quantity: (row['quantity'] is int)
              ? (row['quantity'] as int).toDouble()
              : (row['quantity'] ?? 1.0) as double,
          discount: (row['discount'] is int)
              ? (row['discount'] as int).toDouble()
              : (row['discount'] ?? 0.0) as double,
          discountPerUnit: (row['discount_per_unit'] as int? ?? 0) == 1,
          discountIsPercent: (row['discount_is_percent'] as int? ?? 0) == 1,
          unitPrice: unitPrice,
          extraCost: extraCost,
          unit: row['unit'] as String?,
          description: row['description'] as String?,
          metadata: ProductMetadata.fromJsonString(row['line_metadata']),
          restocked: (row['restocked'] as int? ?? 1) == 1,
          batchId: row['batch_id'] as String?,
        ));
      } catch (e, stackTrace) {
        AppLogger.e(_tag, 'Error parsing invoice item row', e, stackTrace);
        continue;
      }
    }

    final payments = await PaymentService.getPaymentsForInvoice(id);

    return Invoice(
      id: id,
      invoiceNumber: i['invoice_number'] as String?,
      customer: customer,
      items: items,
      date: DateTime.parse(i['date'] as String),
      notes: i['notes'] as String?,
      privateNotes: i['private_notes'] as String?,
      taxRate: (i['tax_rate'] is int)
          ? (i['tax_rate'] as int).toDouble()
          : (i['tax_rate'] ?? 0.0) as double,
      type: i['type'] as String,
      invoiceTitle: i['invoice_title'] as String?,
      currencyCode: i['currency_code'] as String? ?? 'INR',
      currencySymbol: i['currency_symbol'] as String? ?? '₹',
      taxMode: TaxModeExtension.fromKey(i['tax_mode'] as String?),
      isInterState: (i['is_interstate'] as int?) == 1,
      placeOfSupply: i['place_of_supply'] as String?,
      reverseCharge: (i['reverse_charge'] as int?) == 1,
      upiId: i['upi_id'] as String?,
      paymentQrId: i['payment_qr_id'] as String?,
      bankAccountId: i['bank_account_id'] as String?,
      dueDate: i['due_date'] != null
          ? DateTime.tryParse(i['due_date'] as String)
          : null,
      quantityLabel: i['quantity_label'] as String?,
      additionalCosts:
          AdditionalCost.listFromJson(i['additional_costs'] as String?),
      previousBalance: (i['previous_balance'] as num?)?.toDouble() ?? 0.0,
      invoiceDiscountType:
          InvoiceDiscountTypeExtension.fromKey(i['invoice_discount_type'] as String?),
      invoiceDiscountValue:
          (i['invoice_discount_value'] as num?)?.toDouble() ?? 0.0,
      hideInvoiceNumber: (i['hide_invoice_number'] as int?) == 1,
      customInvoiceNumber: i['custom_invoice_number'] as String?,
      customFields: CustomFieldValue.listFromJson(i['custom_fields'] as String?),
      status: i['status'] as String?,
      convertedToInvoiceId: i['converted_to_invoice_id'] as String?,
      convertedFromInvoiceId: i['converted_from_invoice_id'] as String?,
      payments: payments,
      originalInvoiceId: i['original_invoice_id'] as String?,
      originalInvoiceNumber: i['original_invoice_number'] as String?,
      originalInvoiceDate: i['original_invoice_date'] != null
          ? DateTime.tryParse(i['original_invoice_date'] as String)
          : null,
      returnReason: i['return_reason'] as String?,
      creditSettlement:
          CreditSettlementExtension.fromKey(i['credit_settlement'] as String?),
      isDraft: (i['is_draft'] as int?) == 1,
    );
  }

  // Get all non-deleted invoices with customer and items
  static Future<List<Invoice>> getAllInvoices() async {
    final db = await dbHelper.database;
    final invoiceMaps = await db.query(
      'invoices',
      where: 'deleted_at IS NULL',
      orderBy: 'id DESC',
    );

    return _buildInvoiceList(invoiceMaps);
  }

  static Future<List<Invoice>> getInvoicesForExport({
    DateTime? fromDate,
    DateTime? toDate,
    int? fromId,
    int? toId,
    String? filterType,
  }) async {
    final db = await dbHelper.database;
    // Drafts have no number yet — not exportable documents.
    final whereParts = <String>['deleted_at IS NULL', 'is_draft = 0'];
    final whereArgs = <dynamic>[];

    if (filterType != null && filterType.isNotEmpty) {
      whereParts.add('type = ?');
      whereArgs.add(filterType);
    }
    if (fromDate != null) {
      whereParts.add('date >= ?');
      whereArgs.add(AppDate.dateKeyStart(fromDate));
    }
    if (toDate != null) {
      whereParts.add('date <= ?');
      whereArgs.add(AppDate.dateKeyEnd(toDate));
    }
    if (fromId != null) {
      whereParts.add('CAST(id AS INTEGER) >= ?');
      whereArgs.add(fromId);
    }
    if (toId != null) {
      whereParts.add('CAST(id AS INTEGER) <= ?');
      whereArgs.add(toId);
    }

    final invoiceMaps = await db.query(
      'invoices',
      where: whereParts.join(' AND '),
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      orderBy: 'date ASC',
    );

    return _buildInvoiceList(invoiceMaps);
  }

  // Lightweight COUNT — no object construction, used for filter preview + cap check.
  static Future<int> countInvoicesForExport({
    DateTime? fromDate,
    DateTime? toDate,
    int? fromId,
    int? toId,
    String? filterType,
  }) async {
    final db = await dbHelper.database;
    // Drafts have no number yet — not exportable documents.
    final whereParts = <String>['deleted_at IS NULL', 'is_draft = 0'];
    final whereArgs = <dynamic>[];

    if (filterType != null && filterType.isNotEmpty) {
      whereParts.add('type = ?');
      whereArgs.add(filterType);
    }
    if (fromDate != null) {
      whereParts.add('date >= ?');
      whereArgs.add(AppDate.dateKeyStart(fromDate));
    }
    if (toDate != null) {
      whereParts.add('date <= ?');
      whereArgs.add(AppDate.dateKeyEnd(toDate));
    }
    if (fromId != null) {
      whereParts.add('CAST(id AS INTEGER) >= ?');
      whereArgs.add(fromId);
    }
    if (toId != null) {
      whereParts.add('CAST(id AS INTEGER) <= ?');
      whereArgs.add(toId);
    }

    final result = await db.rawQuery(
      'SELECT COUNT(*) AS cnt FROM invoices WHERE ${whereParts.join(' AND ')}',
      whereArgs.isEmpty ? null : whereArgs,
    );
    return (result.first['cnt'] as int?) ?? 0;
  }

  // ─────────────────────────────────────────────
  // Paginated Invoice Fetching (DB-level)
  static Future<List<Invoice>> getInvoicesPaginated({
    int page = 0,
    int pageSize = 50,
    String searchQuery = '',
    String? filterType,
    String orderBy = 'id',
    bool orderAscending = false,
    String? customerId,
    InvoiceListFilter filter = const InvoiceListFilter(),
  }) async {
    final db = await dbHelper.database;

    final (where, whereArgs) =
        _listWhere(searchQuery, filterType, customerId, filter);
    final order = orderAscending ? 'ASC' : 'DESC';
    final orderClause = orderBy == 'customer_name'
        ? 'customer_name COLLATE NOCASE $order'
        : '$orderBy $order';

    if (filter.needsBalance) {
      final ids = await _idsPassingBalanceFilter(
          db, where, whereArgs, filter, orderClause);
      final pageIds = ids.skip(page * pageSize).take(pageSize).toList();
      if (pageIds.isEmpty) return [];
      // pageIds <= pageSize (max 100) — well under the 999-variable limit.
      final pageMaps = await db.query(
        'invoices',
        where: 'id IN (${List.filled(pageIds.length, '?').join(',')})',
        whereArgs: pageIds,
        orderBy: orderClause,
      );
      return _buildInvoiceList(pageMaps);
    }

    final invoiceMaps = await db.query(
      'invoices',
      where: where,
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      orderBy: orderClause,
      limit: pageSize,
      offset: page * pageSize,
    );

    return _buildInvoiceList(invoiceMaps);
  }

  static Future<int> getInvoiceCount({
    String searchQuery = '',
    String? filterType,
    String? customerId,
    InvoiceListFilter filter = const InvoiceListFilter(),
  }) async {
    final db = await dbHelper.database;

    final (where, whereArgs) =
        _listWhere(searchQuery, filterType, customerId, filter);
    if (filter.needsBalance) {
      return (await _idsPassingBalanceFilter(
              db, where, whereArgs, filter, 'id DESC'))
          .length;
    }
    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM invoices WHERE $where',
      whereArgs.isEmpty ? null : whereArgs,
    );
    return (result.first.values.first as int?) ?? 0;
  }

  /// WHERE clause shared by [getInvoicesPaginated] and [getInvoiceCount] —
  /// everything in [filter] that's expressible on stored columns.
  static (String, List<Object?>) _listWhere(String searchQuery,
      String? filterType, String? customerId, InvoiceListFilter filter) {
    final whereParts = <String>['deleted_at IS NULL'];
    final whereArgs = <Object?>[];

    if (searchQuery.isNotEmpty) {
      whereParts.add('(customer_name LIKE ? OR id LIKE ? OR invoice_number LIKE ?)');
      whereArgs.addAll(['%$searchQuery%', '%$searchQuery%', '%$searchQuery%']);
    }
    if (filterType != null && filterType.isNotEmpty) {
      whereParts.add('type = ?');
      whereArgs.add(filterType);
    }
    if (customerId != null && customerId.isNotEmpty) {
      whereParts.add('customer_id = ?');
      whereArgs.add(customerId);
    }
    if (filter.dateFrom != null) {
      whereParts.add('date >= ?');
      whereArgs.add(AppDate.dateKeyStart(filter.dateFrom!));
    }
    if (filter.dateTo != null) {
      whereParts.add('date <= ?');
      whereArgs.add(AppDate.dateKeyEnd(filter.dateTo!));
    }
    const numberExpr = 'CAST(COALESCE(invoice_number, id) AS INTEGER)';
    if (filter.numberFrom != null) {
      whereParts.add('$numberExpr >= ?');
      whereArgs.add(filter.numberFrom);
    }
    if (filter.numberTo != null) {
      whereParts.add('$numberExpr <= ?');
      whereArgs.add(filter.numberTo);
    }
    if (filter.dueDate != 'all') {
      final today = InvoiceCalculator.dateOnly(DateTime.now());
      final DateTime? end = switch (filter.dueDate) {
        'due_today' => DateTime(today.year, today.month, today.day + 1),
        'due_week' => today.add(const Duration(days: 7)),
        'due_month' => DateTime(today.year, today.month + 1, today.day),
        _ => null, // 'overdue': due before today; balance checked in Dart
      };
      whereParts.add('due_date IS NOT NULL');
      if (end == null) {
        whereParts.add('due_date < ?');
        whereArgs.add(AppDate.dateKeyStart(today));
      } else {
        whereParts.add('due_date >= ? AND due_date < ?');
        whereArgs.addAll([AppDate.dateKeyStart(today), AppDate.dateKeyStart(end)]);
      }
    }
    // Drafts owe nothing yet — keep them out of due-date / payment filters.
    if (filter.dueDate != 'all' ||
        (filter.paymentStatus != 'all' && filter.paymentStatus != 'declined')) {
      whereParts.add('is_draft = 0');
    }
    // Declined is a stored status, so both declined filters run in SQL.
    if (filter.paymentStatus == 'declined') {
      whereParts.add("status = 'declined'");
    } else if (filter.hideDeclined) {
      whereParts.add("(status IS NULL OR status != 'declined')");
    }
    return (whereParts.join(' AND '), whereArgs);
  }

  /// Ids (in [orderClause] order) of invoices matching [where] whose balance
  /// passes [filter]'s hidePaid / overdue / paymentStatus. Invoice totals
  /// aren't stored, so they're computed here over the SQL-filtered set
  /// (Issues.md #41 would make this plain SQL).
  static Future<List<String>> _idsPassingBalanceFilter(
    Database db,
    String where,
    List<Object?> whereArgs,
    InvoiceListFilter filter,
    String orderClause,
  ) async {
    final rows = await db.query(
      'invoices',
      columns: [
        'id',
        'type',
        'status',
        'due_date',
        'tax_rate',
        'tax_mode',
        'additional_costs',
        'invoice_discount_type',
        'invoice_discount_value',
      ],
      where: where,
      whereArgs: whereArgs,
      orderBy: orderClause,
    );
    if (rows.isEmpty) return [];

    final subquery = '(SELECT id FROM invoices WHERE $where)';
    final itemRows = await db.rawQuery(
      'SELECT invoice_id, unit_price, product_price, quantity, discount, '
      'discount_per_unit, discount_is_percent, extra_cost, product_tax_rate, product_price_includes_tax '
      'FROM invoice_items WHERE invoice_id IN $subquery ORDER BY rowid ASC',
      whereArgs,
    );
    final paymentRows = await db.rawQuery(
      'SELECT invoice_id, COALESCE(SUM(amount_paid), 0.0) as paid '
      'FROM invoice_payments WHERE invoice_id IN $subquery '
      'GROUP BY invoice_id',
      whereArgs,
    );

    final itemsByInvoice = <String, List<Map<String, dynamic>>>{};
    for (final row in itemRows) {
      itemsByInvoice.putIfAbsent(row['invoice_id'] as String, () => []).add(row);
    }
    final paidByInvoice = <String, double>{
      for (final row in paymentRows)
        row['invoice_id'] as String: (row['paid'] as num).toDouble()
    };

    final ids = <String>[];
    for (final row in rows) {
      final id = row['id'] as String;
      // Declined invoices owe nothing — keep them out of overdue/payment-status filters.
      final paymentFilter = filter.paymentStatus != 'all' &&
          filter.paymentStatus != 'declined'; // 'declined' is done in SQL
      if (row['status'] == 'declined' &&
          (filter.dueDate == 'overdue' || paymentFilter)) {
        continue;
      }
      final taxMode = TaxModeExtension.fromKey(row['tax_mode'] as String?);
      final taxRate = (row['tax_rate'] as num?)?.toDouble() ?? 0.0;
      final total = InvoiceTotalsCalculator.totals(
        lines: (itemsByInvoice[id] ?? []).map((r) =>
            InvoiceTotalsCalculator.lineFromDbRow(r,
                taxMode: taxMode, globalTaxRatePercent: taxRate * 100)),
        taxMode: taxMode,
        globalTaxRate: taxRate,
        globalTaxRateFormat: TaxRateFormat.fraction,
        additionalCosts:
            AdditionalCost.listFromJson(row['additional_costs'] as String?),
        invoiceDiscountType: InvoiceDiscountTypeExtension.fromKey(
            row['invoice_discount_type'] as String?),
        invoiceDiscountValue:
            (row['invoice_discount_value'] as num?)?.toDouble() ?? 0.0,
      ).total;
      final paid = paidByInvoice[id] ?? 0.0;
      final outstanding =
          InvoiceCalculator.outstanding(total: total, paid: paid);

      if (filter.hidePaid &&
          row['type'] == 'Invoice' &&
          outstanding <= InvoiceCalculator.moneyEpsilon) {
        continue;
      }
      if (filter.dueDate == 'overdue' &&
          !InvoiceCalculator.isOverdue(
            dueDate: DateTime.tryParse(row['due_date'] as String? ?? ''),
            outstanding: outstanding,
          )) {
        continue;
      }
      if (paymentFilter &&
          InvoiceCalculator.paymentStatus(total: total, paid: paid).name !=
              filter.paymentStatus) {
        continue;
      }
      ids.add(id);
    }
    return ids;
  }

  // Used to gate whether numbering settings (prefix/starting number) can
  // still be changed — drafts never consumed a number, so they don't count
  // even though trashed (soft-deleted) rows deliberately do.
  static Future<int> getTotalInvoiceCountIncludingTrashed() async {
    final db = await dbHelper.database;
    final result =
        await db.rawQuery('SELECT COUNT(*) FROM invoices WHERE is_draft = 0');
    return (result.first.values.first as int?) ?? 0;
  }

  // ─────────────────────────────────────────────
  // Soft Delete
  static Future<void> softDeleteInvoice(String id) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      // Final credit notes are removed only by ReturnService.voidCreditNote,
      // which also reverses their stock and credit; a draft has neither.
      // An invoice with active credit / debit notes waits until they're gone.
      await txn.update(
        'invoices',
        {'deleted_at': DateTime.now().toIso8601String()},
        where: "id = ? AND (type != 'Credit Note' OR is_draft = 1) "
            // Delivered / invoiced delivery notes stay; cancel them first.
            "AND NOT (type = 'Delivery Note' AND COALESCE(status, '') IN ('delivered', 'converted')) "
            'AND NOT EXISTS (SELECT 1 FROM invoices cn '
            'WHERE cn.original_invoice_id = invoices.id '
            "AND $_activeNoteSql AND cn.deleted_at IS NULL)",
        whereArgs: [id],
      );
      await _unlinkSourceQuotation(txn, id);
    });
  }

  static Future<void> restoreInvoice(String id) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      // A trashed final credit note was voided — restoring it would revive a
      // note with no stock or credit behind it (drafts restore fine). A debit
      // note or draft credit note stays in trash while
      // its invoice is declined or trashed.
      await txn.update(
        'invoices',
        {'deleted_at': null},
        where: "id = ? AND (type != 'Credit Note' OR is_draft = 1) "
            // IS NOT NULL: a standalone delivery note has no invoice, and
            // `NULL IN (...)` is NULL, which would block its restore.
            "AND NOT (type IN ('Credit Note', 'Debit Note', 'Delivery Note') "
            'AND original_invoice_id IS NOT NULL AND original_invoice_id IN '
            "(SELECT id FROM invoices WHERE deleted_at IS NOT NULL "
            "OR status = 'declined')) "
            // One active delivery note per invoice: an uncancelled one stays
            // in trash while its invoice already has another.
            "AND NOT (type = 'Delivery Note' AND COALESCE(status, '') != 'declined' "
            'AND EXISTS (SELECT 1 FROM invoices o '
            'WHERE o.original_invoice_id = invoices.original_invoice_id '
            "AND o.type = 'Delivery Note' AND o.id != invoices.id "
            "AND o.deleted_at IS NULL AND COALESCE(o.status, '') != 'declined'))",
        whereArgs: [id],
      );
      // Re-link the source quotation — unless the invoice is declined, the
      // quotation was converted into another invoice while this one was
      // trashed, or the user declined / cancelled the source meanwhile (that
      // choice stands; the trash dialog warns before restoring).
      await txn.rawUpdate(
        "UPDATE invoices SET status = 'converted', converted_to_invoice_id = ? "
        'WHERE converted_to_invoice_id IS NULL '
        "AND COALESCE(status, '') != 'declined' AND id = "
        '(SELECT converted_from_invoice_id FROM invoices '
        "WHERE id = ? AND (status IS NULL OR status != 'declined'))",
        [id, id],
      );
    });
  }

  /// Sends the quotation (or delivery note) that was converted into invoice
  /// [invoiceId] back to 'accepted' ('delivered' for a delivery note) and
  /// clears its link, so it can be converted again. No-op when no document
  /// currently points at [invoiceId].
  static Future<void> _unlinkSourceQuotation(
      Transaction txn, String invoiceId) async {
    await txn.rawUpdate(
      "UPDATE invoices SET status = CASE WHEN type = 'Delivery Note' "
      "THEN 'delivered' ELSE 'accepted' END, converted_to_invoice_id = NULL "
      'WHERE converted_to_invoice_id = ?',
      [invoiceId],
    );
  }

  /// Credit / debit notes, and delivery notes not cancelled, that keep their
  /// source invoice (alias `cn`) from being voided or deleted.
  static const _activeNoteSql = "(cn.type IN ('Credit Note', 'Debit Note') "
      "OR (cn.type = 'Delivery Note' AND (cn.status IS NULL OR cn.status != 'declined')))";

  // ─────────────────────────────────────────────
  // Delivery note lifecycle (DeliveryNotePlan.md §4). Neither touches stock.
  /// Open → Delivered. No-op for drafts or any other status.
  static Future<void> markDeliveryNoteDelivered(String id) async {
    final db = await dbHelper.database;
    await db.update('invoices', {'status': 'delivered'},
        where: "id = ? AND type = 'Delivery Note' AND is_draft = 0 "
            'AND status IS NULL',
        whereArgs: [id]);
  }

  /// Open / Delivered → Cancelled ('declined'). One-way; no-op for drafts
  /// and invoiced notes.
  static Future<void> cancelDeliveryNote(String id) async {
    final db = await dbHelper.database;
    await db.update('invoices', {'status': 'declined'},
        where: "id = ? AND type = 'Delivery Note' AND is_draft = 0 "
            "AND (status IS NULL OR status = 'delivered')",
        whereArgs: [id]);
  }

  // ─────────────────────────────────────────────
  // Quotation lifecycle
  static Future<void> setInvoiceStatus(String id, String status) async {
    final db = await dbHelper.database;
    await db.update(
      'invoices',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ─────────────────────────────────────────────
  // Invoice / receipt decline (Cancel / Void) — voids the sale and, unless
  // [restock] is false (goods never came back), returns its stock. One-way:
  // a 'declined' sale can't be un-declined (would need to re-deduct stock
  // that may no longer be available).
  static Future<void> declineInvoice(String id, {bool restock = true}) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      // Status flip + stock return in one transaction. The status guard makes
      // a repeat call a no-op, so stock is never returned twice.
      final changed = await txn.update(
        'invoices',
        {'status': 'declined'},
        // Drafts never took stock out, so declining one would add stock back.
        where: "id = ? AND type IN ('Invoice', 'Receipt') AND is_draft = 0 "
            "AND (status IS NULL OR status != 'declined') "
            // Paid money must be removed first — see _declineInvoice in the list.
            'AND NOT EXISTS (SELECT 1 FROM invoice_payments '
            'WHERE invoice_payments.invoice_id = invoices.id) '
            // Active notes must go first: a credit note's qty is already
            // restocked, and a debit note would stay owed on a void sale.
            'AND NOT EXISTS (SELECT 1 FROM invoices cn '
            "WHERE cn.original_invoice_id = invoices.id "
            "AND $_activeNoteSql AND cn.deleted_at IS NULL)",
        whereArgs: [id],
      );
      if (changed == 0) return;

      final items = restock
          ? await txn.query('invoice_items',
              columns: ['product_id', 'quantity', 'batch_id'],
              where: 'invoice_id = ?',
              whereArgs: [id])
          : const <Map<String, Object?>>[];
      for (final item in items) {
        final productId = item['product_id'] as String?;
        if (productId != null && await BatchService.tracksProduct(productId, ex: txn)) {
          await BatchService.reconcileProduct(productId, ex: txn);
          final batch = await BatchService.pickForReturn(productId,
              batchId: item['batch_id'] as String?, ex: txn);
          await BatchService.moveForSale(batch.id, (item['quantity'] as num).round(),
              invoiceId: id, date: DateTime.now(), notes: 'invoice void', ex: txn);
          continue;
        }
        await txn.rawUpdate(
          'UPDATE products SET stock = stock + ? '
          'WHERE id = ? AND (unlimited_stock IS NULL OR unlimited_stock = 0)',
          [(item['quantity'] as num).round(), item['product_id']],
        );
      }
      await _unlinkSourceQuotation(txn, id);
    });
  }

  static Future<void> permanentDeleteInvoice(String id) async {
    final db = await dbHelper.database;
    final hasNotes = (await db.rawQuery(
      "SELECT 1 FROM invoices cn WHERE cn.original_invoice_id = ? "
      "AND $_activeNoteSql AND cn.deleted_at IS NULL LIMIT 1",
      [id],
    ))
        .isNotEmpty;
    if (hasNotes) {
      throw StateError('Invoice $id has credit / debit / delivery notes: remove them first');
    }
    await db.transaction((txn) async {
      await _unlinkSourceQuotation(txn, id);
      await txn.delete('invoice_items', where: 'invoice_id = ?', whereArgs: [id]);
      await txn.delete('invoice_payments', where: 'invoice_id = ?', whereArgs: [id]);
      // A credit note's leftover credit / refund rows go with it.
      await txn.delete('customer_credits', where: 'source_id = ?', whereArgs: [id]);
      await txn.delete('refunds', where: 'credit_note_id = ?', whereArgs: [id]);
      await txn.delete('invoices', where: 'id = ?', whereArgs: [id]);
    });
    // Its photos go too, once the invoice itself is gone for good.
    await InvoiceAttachmentService.deleteAll(id);
  }

  static Future<List<Invoice>> getDeletedInvoices() async {
    final db = await dbHelper.database;
    final invoiceMaps = await db.query(
      'invoices',
      where: 'deleted_at IS NOT NULL',
      orderBy: 'deleted_at DESC',
    );
    return _buildInvoiceList(invoiceMaps);
  }

  // ─────────────────────────────────────────────
  // Hard Delete (legacy — kept for backward compat; uses transaction)
  static Future<void> deleteInvoice(String id) async {
    await permanentDeleteInvoice(id);
  }

  // ─────────────────────────────────────────────
  // Private helper: build Invoice list from raw DB rows.
  // Payments are batch-loaded in a single query (no N+1).
  static Future<List<Invoice>> _buildInvoiceList(
    List<Map<String, dynamic>> invoiceMaps,
  ) async {
    if (invoiceMaps.isEmpty) return [];

    final invoices = <Invoice>[];
    // All items for these invoices in one batched query (was one per invoice).
    final itemsByInvoice = await InvoiceItemService.getInvoiceItemsForInvoiceIds(
        invoiceMaps.map((m) => m['id'] as String?).nonNulls.toList());

    for (var map in invoiceMaps) {
      final invoiceId = map['id'] as String?;
      final dateString = map['date'] as String?;
      final type = map['type'] as String? ?? '';
      final notes = map['notes'] as String? ?? '';
      final taxRateRaw = map['tax_rate'];

      if (invoiceId == null || dateString == null) continue;

      final customer = Customer.fromMap({
        'id': map['customer_id'],
        'name': map['customer_name'],
        'email': map['customer_email'],
        'phone': map['customer_phone'],
        'address': map['customer_address'],
        'gstin': map['customer_gstin'],
        'business_name': map['customer_business_name'] ?? '',
        'shipping_same_as_billing': map['customer_shipping_same_as_billing'],
        'shipping_name': map['customer_shipping_name'],
        'shipping_phone': map['customer_shipping_phone'],
        'shipping_address': map['customer_shipping_address'],
        'dob': map['customer_dob'],
        'age': map['customer_age'],
        'gender': map['customer_gender'],
        'custom_fields': map['customer_custom_fields'],
      });

      final items = itemsByInvoice[invoiceId] ?? [];
      invoices.add(
        Invoice(
          id: invoiceId,
          invoiceNumber: map['invoice_number'] as String?,
          customer: customer,
          items: items,
          date: DateTime.tryParse(dateString) ?? DateTime.now(),
          notes: notes,
          taxRate: (taxRateRaw is int)
              ? taxRateRaw.toDouble()
              : (taxRateRaw as double? ?? 0.0),
          type: type,
          invoiceTitle: map['invoice_title'] as String?,
          currencyCode: map['currency_code'] as String? ?? 'INR',
          currencySymbol: map['currency_symbol'] as String? ?? '₹',
          taxMode: TaxModeExtension.fromKey(map['tax_mode'] as String?),
          isInterState: (map['is_interstate'] as int?) == 1,
          placeOfSupply: map['place_of_supply'] as String?,
          reverseCharge: (map['reverse_charge'] as int?) == 1,
          upiId: map['upi_id'] as String?,
          paymentQrId: map['payment_qr_id'] as String?,
          bankAccountId: map['bank_account_id'] as String?,
          dueDate: map['due_date'] != null
              ? DateTime.tryParse(map['due_date'] as String)
              : null,
          quantityLabel: map['quantity_label'] as String?,
          additionalCosts:
              AdditionalCost.listFromJson(map['additional_costs'] as String?),
          previousBalance: (map['previous_balance'] as num?)?.toDouble() ?? 0.0,
          invoiceDiscountType: InvoiceDiscountTypeExtension.fromKey(
              map['invoice_discount_type'] as String?),
          invoiceDiscountValue:
              (map['invoice_discount_value'] as num?)?.toDouble() ?? 0.0,
          hideInvoiceNumber: (map['hide_invoice_number'] as int?) == 1,
          customInvoiceNumber: map['custom_invoice_number'] as String?,
          privateNotes: map['private_notes'] as String?,
          customFields:
              CustomFieldValue.listFromJson(map['custom_fields'] as String?),
          originalInvoiceId: map['original_invoice_id'] as String?,
          originalInvoiceNumber: map['original_invoice_number'] as String?,
          originalInvoiceDate: map['original_invoice_date'] != null
              ? DateTime.tryParse(map['original_invoice_date'] as String)
              : null,
          returnReason: map['return_reason'] as String?,
          creditSettlement: CreditSettlementExtension.fromKey(
              map['credit_settlement'] as String?),
          status: map['status'] as String?,
          convertedToInvoiceId: map['converted_to_invoice_id'] as String?,
          convertedFromInvoiceId: map['converted_from_invoice_id'] as String?,
          isDraft: (map['is_draft'] as int?) == 1,
        ),
      );
    }

    // Batch-load all payments for this page in one query, then assign
    final db = await dbHelper.database;
    final ids = invoices.map((inv) => inv.id).toList();
    final paymentRows = await queryInChunks(
      ids,
      (chunk, placeholders) => db.rawQuery(
        'SELECT * FROM invoice_payments '
        'WHERE invoice_id IN ($placeholders) '
        'ORDER BY invoice_id, date_paid ASC, rowid ASC',
        chunk,
      ),
    );

    // Group payments by invoice_id
    final paymentsByInvoice = <String, List<dynamic>>{};
    for (final row in paymentRows) {
      final invId = row['invoice_id'] as String;
      paymentsByInvoice.putIfAbsent(invId, () => []).add(row);
    }

    for (final invoice in invoices) {
      final rows = paymentsByInvoice[invoice.id] ?? [];
      invoice.payments = rows
          .map((r) => InvoicePayment.fromMap(r as Map<String, dynamic>))
          .toList();
    }

    return invoices;
  }

  // ─────────────────────────────────────────────
  // Dashboard-specific targeted queries

  /// Returns invoice count, total revenue collected, and total outstanding
  /// using batch SQL — avoids loading full Invoice objects for summary data.
  ///
  /// Money is strictly per-currency (M10, same rule as ReportService):
  /// [currencyCode] is REQUIRED and both [revenue] and [outstanding] sum
  /// only invoices in that currency — amounts in different currencies are
  /// never added together, as no exchange-rate conversion is performed.
  /// Legacy rows with `currency_code IS NULL` count toward every currency
  /// (they predate per-invoice currency). [count] is the only unscoped
  /// figure: it counts invoices, not money, so it cannot mix currencies.
  static Future<({int count, double revenue, double outstanding})>
      getDashboardFinancials({required String currencyCode}) async {
    final db = await dbHelper.database;

    // Count — drafts aren't a committed transaction yet.
    final countResult = await db.rawQuery(
      'SELECT COUNT(*) as cnt FROM invoices WHERE type = ? AND deleted_at IS NULL '
      "AND is_draft = 0 AND (status IS NULL OR status != 'declined')",
      ['Invoice'],
    );
    final count = (countResult.first['cnt'] as int?) ?? 0;

    // Revenue: pure SQL — no item loading needed
    final revenueResult = await db.rawQuery(
      'SELECT COALESCE(SUM(ip.amount_paid), 0.0) as revenue '
      'FROM invoice_payments ip '
      'JOIN invoices i ON ip.invoice_id = i.id '
      'WHERE i.type = ? AND i.deleted_at IS NULL '
      "AND i.is_draft = 0 AND (i.status IS NULL OR i.status != 'declined') "
      "AND (ip.payment_method IS NULL OR ip.payment_method != '$badDebtPaymentMethod') "
      'AND (i.currency_code = ? OR i.currency_code IS NULL)',
      ['Invoice', currencyCode],
    );
    final revenue = (revenueResult.first['revenue'] as num?)?.toDouble() ?? 0.0;

    // Outstanding: batch-load invoice rows + items + payments (3 queries, no N+1)
    final invoiceRows = await db.query(
      'invoices',
      columns: [
        'id',
        'tax_rate',
        'tax_mode',
        'additional_costs',
        'invoice_discount_type',
        'invoice_discount_value',
      ],
      where: "type = ? AND deleted_at IS NULL AND is_draft = 0 "
          "AND (status IS NULL OR status != 'declined') "
          'AND (currency_code = ? OR currency_code IS NULL)',
      whereArgs: ['Invoice', currencyCode],
    );

    if (invoiceRows.isEmpty) {
      return (count: count, revenue: revenue, outstanding: 0.0);
    }

    // Subquery instead of one `?` per id — see Issues.md #36.
    // Same currency scope as the queries above.
    final invoiceSubquery = "(SELECT id FROM invoices "
        "WHERE type = 'Invoice' AND deleted_at IS NULL "
        "AND (status IS NULL OR status != 'declined') "
        "AND (currency_code = ? OR currency_code IS NULL))";

    final itemRows = await db.rawQuery(
      'SELECT invoice_id, unit_price, product_price, quantity, discount, '
      'discount_per_unit, discount_is_percent, extra_cost, product_tax_rate, product_price_includes_tax '
      'FROM invoice_items WHERE invoice_id IN $invoiceSubquery ORDER BY rowid ASC',
      [currencyCode],
    );

    final paymentSums = await db.rawQuery(
      'SELECT invoice_id, COALESCE(SUM(amount_paid), 0.0) as paid '
      'FROM invoice_payments WHERE invoice_id IN $invoiceSubquery '
      'GROUP BY invoice_id',
      [currencyCode],
    );

    final itemsByInvoice = <String, List<Map<String, dynamic>>>{};
    for (final row in itemRows) {
      final invId = row['invoice_id'] as String;
      itemsByInvoice
          .putIfAbsent(invId, () => [])
          .add(row as Map<String, dynamic>);
    }

    final paidByInvoice = <String, double>{};
    for (final row in paymentSums) {
      paidByInvoice[row['invoice_id'] as String] =
          (row['paid'] as num).toDouble();
    }

    double outstanding = 0.0;
    for (final inv in invoiceRows) {
      final invId = inv['id'] as String;
      final taxRate = (inv['tax_rate'] as num?)?.toDouble() ?? 0.0;
      final taxMode = inv['tax_mode'] as String? ?? 'global';
      final invTaxMode = TaxModeExtension.fromKey(taxMode);
      final items = itemsByInvoice[invId] ?? [];

      final totals = InvoiceTotalsCalculator.totals(
        lines: items.map((r) => InvoiceTotalsCalculator.lineFromDbRow(r,
            taxMode: invTaxMode, globalTaxRatePercent: taxRate * 100)),
        taxMode: invTaxMode,
        globalTaxRate: taxRate,
        globalTaxRateFormat: TaxRateFormat.fraction,
        additionalCosts:
            AdditionalCost.listFromJson(inv['additional_costs'] as String?),
        invoiceDiscountType: InvoiceDiscountTypeExtension.fromKey(
            inv['invoice_discount_type'] as String?),
        invoiceDiscountValue:
            (inv['invoice_discount_value'] as num?)?.toDouble() ?? 0.0,
      );
      final total = totals.total;
      final paid = paidByInvoice[invId] ?? 0.0;
      outstanding += InvoiceCalculator.outstanding(total: total, paid: paid);
    }

    return (count: count, revenue: revenue, outstanding: outstanding);
  }

  /// Active (not cancelled, not trashed) delivery note of each invoice in
  /// [invoiceIds] — one per invoice. For the invoice list badge, the
  /// "Create Delivery Note" rule and the void / delete messages.
  static Future<Map<String, Invoice>> getActiveDeliveryNotes(
      List<String> invoiceIds) async {
    if (invoiceIds.isEmpty) return {};
    final db = await dbHelper.database;
    final rows = await db.query(
      'invoices',
      where: "original_invoice_id IN (${List.filled(invoiceIds.length, '?').join(',')}) "
          "AND type = 'Delivery Note' AND deleted_at IS NULL "
          "AND (status IS NULL OR status != 'declined')",
      whereArgs: invoiceIds,
    );
    return {
      for (final n in await _buildInvoiceList(rows)) n.originalInvoiceId!: n,
    };
  }

  /// Most recent [limit] invoices across all types. Delivery notes only when
  /// [includeDeliveryNotes] (their Accessibility toggle is on).
  static Future<List<Invoice>> getRecentInvoices(
      {int limit = 5, bool includeDeliveryNotes = false}) async {
    final db = await dbHelper.database;
    final rows = await db.query(
      'invoices',
      where: includeDeliveryNotes
          ? 'deleted_at IS NULL'
          : "deleted_at IS NULL AND type != 'Delivery Note'",
      orderBy: 'id DESC',
      limit: limit,
    );
    return _buildInvoiceList(rows);
  }

  /// Invoices with due_date = today or tomorrow that are not fully paid.
  static Future<List<Invoice>> getDueSoonInvoices() async {
    final db = await dbHelper.database;
    final now = DateTime.now();
    final todayStart = AppDate.dateKeyStart(now);
    final tomorrowEnd = AppDate.dateKeyStart(DateTime(now.year, now.month, now.day + 2));
    final rows = await db.query(
      'invoices',
      where: 'deleted_at IS NULL AND type = ? AND is_draft = 0 '
          'AND due_date IS NOT NULL AND due_date >= ? AND due_date < ?',
      whereArgs: ['Invoice', todayStart, tomorrowEnd],
      orderBy: 'due_date ASC',
    );
    final invoices = await _buildInvoiceList(rows);
    return invoices
        .where((inv) =>
            inv.status != 'declined' &&
            inv.outstandingBalance > InvoiceCalculator.moneyEpsilon)
        .toList();
  }

  /// Invoices past their due_date that are not fully paid, up to [limit] rows.
  static Future<List<Invoice>> getOverdueInvoices({int limit = 10}) async {
    final db = await dbHelper.database;
    final todayStart = AppDate.dateKeyStart(DateTime.now());
    // Fetch more than limit to account for some already being paid
    final rows = await db.query(
      'invoices',
      where: 'deleted_at IS NULL AND type = ? AND is_draft = 0 '
          'AND due_date IS NOT NULL AND due_date < ?',
      whereArgs: ['Invoice', todayStart],
      orderBy: 'due_date ASC',
      limit: limit * 3,
    );
    final invoices = await _buildInvoiceList(rows);
    final overdue = invoices
        .where((inv) =>
            inv.status != 'declined' &&
            InvoiceCalculator.isOverdue(
              dueDate: inv.dueDate,
              outstanding: inv.outstandingBalance,
            ))
        .toList();
    return overdue.length > limit ? overdue.sublist(0, limit) : overdue;
  }

  /// This customer's not-fully-paid invoices, oldest first, across all
  /// currencies — for applying one payment across several open invoices.
  static Future<List<Invoice>> getOpenInvoicesForCustomer(String customerId) async {
    final db = await dbHelper.database;
    final rows = await db.query(
      'invoices',
      where: 'deleted_at IS NULL AND type = ? AND is_draft = 0 AND customer_id = ?',
      whereArgs: ['Invoice', customerId],
      orderBy: 'date ASC',
    );
    final invoices = await _buildInvoiceList(rows);
    return invoices
        .where((inv) =>
            inv.status != 'declined' &&
            inv.outstandingBalance > InvoiceCalculator.moneyEpsilon)
        .toList();
  }

  /// Distinct customer_id values that have at least one non-deleted invoice
  /// of [filterType] (or any type, if null) — for narrowing a customer
  /// picker to only customers actually present in the invoice list.
  static Future<List<({String id, String name})>> getCustomersWithInvoices(
      {String? filterType}) async {
    final db = await dbHelper.database;
    final whereParts = ["deleted_at IS NULL", "customer_id IS NOT NULL", "customer_id != ''"];
    final args = <Object?>[];
    if (filterType != null && filterType.isNotEmpty) {
      whereParts.add('type = ?');
      args.add(filterType);
    }
    final rows = await db.rawQuery(
      'SELECT DISTINCT customer_id, customer_name FROM invoices WHERE ${whereParts.join(' AND ')}',
      args,
    );
    final byId = <String, String>{};
    for (final r in rows) {
      byId[r['customer_id'] as String] = (r['customer_name'] as String?) ?? '';
    }
    return byId.entries.map((e) => (id: e.key, name: e.value)).toList();
  }

  /// Revenue grouped by month for the last [months] calendar months.
  /// Returns rows with keys 'month' (YYYY-MM string) and 'revenue' (double).
  /// Per-currency like [getDashboardFinancials]: [currencyCode] is REQUIRED
  /// so the chart never adds payments from different currencies together.
  static Future<List<Map<String, dynamic>>> getMonthlyRevenue(
      {required String currencyCode, int months = 6}) async {
    final db = await dbHelper.database;
    final cutoff = DateTime.now().subtract(Duration(days: months * 31));
    final cutoffStr =
        '${cutoff.year.toString().padLeft(4, '0')}-${cutoff.month.toString().padLeft(2, '0')}-01';
    final rows = await db.rawQuery(
      "SELECT substr(ip.date_paid, 1, 7) as month, "
      "COALESCE(SUM(ip.amount_paid), 0.0) as revenue "
      "FROM invoice_payments ip "
      "JOIN invoices i ON ip.invoice_id = i.id "
      "WHERE i.type = 'Invoice' AND i.deleted_at IS NULL AND i.is_draft = 0 "
      "AND (i.status IS NULL OR i.status != 'declined') "
      "AND (ip.payment_method IS NULL OR ip.payment_method != '$badDebtPaymentMethod') "
      "AND substr(ip.date_paid, 1, 10) >= ? "
      "AND (i.currency_code = ? OR i.currency_code IS NULL) "
      "GROUP BY substr(ip.date_paid, 1, 7) "
      "ORDER BY month ASC",
      [cutoffStr, currencyCode],
    );
    return rows
        .map((r) => {
              'month': r['month'] as String,
              'revenue': (r['revenue'] as num).toDouble()
            })
        .toList();
  }

  /// Top [limit] customers by total payments received, in [currencyCode]
  /// only — payments in other currencies are never added to the total.
  static Future<List<Map<String, dynamic>>> getTopCustomers(
      {required String currencyCode, int limit = 5}) async {
    final db = await dbHelper.database;
    final rows = await db.rawQuery(
      'SELECT i.customer_name, '
      "COALESCE(SUM(CASE WHEN ip.payment_method = '$badDebtPaymentMethod' "
      'THEN 0 ELSE ip.amount_paid END), 0.0) as total_paid, '
      'COUNT(DISTINCT i.id) as invoice_count '
      'FROM invoices i '
      'LEFT JOIN invoice_payments ip ON i.id = ip.invoice_id '
      "WHERE i.type = 'Invoice' AND i.deleted_at IS NULL AND i.is_draft = 0 "
      "AND (i.status IS NULL OR i.status != 'declined') "
      'AND (i.currency_code = ? OR i.currency_code IS NULL) '
      'GROUP BY i.customer_name '
      'ORDER BY total_paid DESC, invoice_count DESC '
      'LIMIT ?',
      [currencyCode, limit],
    );
    return rows
        .map((r) => {
              'customer_name': r['customer_name'] as String? ?? '',
              'total_paid': (r['total_paid'] as num).toDouble(),
              'invoice_count': (r['invoice_count'] as int?) ?? 0,
            })
        .toList();
  }

  /// Top [limit] products by total units sold, in [currencyCode] only.
  /// Quantities are unitless, but the ranking must describe the same
  /// invoices as the currency-scoped revenue above it — a product ranked
  /// on USD invoices while the dashboard shows INR revenue would be
  /// incoherent.
  static Future<List<Map<String, dynamic>>> getTopProducts(
      {required String currencyCode, int limit = 5}) async {
    final db = await dbHelper.database;
    final rows = await db.rawQuery(
      'SELECT ii.product_name, COALESCE(SUM(ii.quantity), 0) as total_qty '
      'FROM invoice_items ii '
      'JOIN invoices i ON ii.invoice_id = i.id '
      "WHERE i.type = 'Invoice' AND i.deleted_at IS NULL AND i.is_draft = 0 "
      "AND (i.status IS NULL OR i.status != 'declined') "
      'AND (i.currency_code = ? OR i.currency_code IS NULL) '
      "AND ii.product_name IS NOT NULL AND ii.product_name != '' "
      'GROUP BY ii.product_name '
      'ORDER BY total_qty DESC '
      'LIMIT ?',
      [currencyCode, limit],
    );
    return rows
        .map((r) => {
              'product_name': r['product_name'] as String? ?? '',
              'total_qty': (r['total_qty'] as num).toDouble(),
            })
        .toList();
  }

  /// Generates the next `id` (primary key) — global sequence across all
  /// types, unchanged from before. Other queries (e.g. "recent invoices")
  /// rely on `id` sorting as a single monotonic sequence, so this must never
  /// be scoped by type.
  static Future<String> generateNextId() async {
    final db = await dbHelper.database;
    // Only all-digit ids form the sequence (UUID ids from older builds are
    // skipped); compare as numbers so '100000000' sorts above '99999999'.
    final result = await db.rawQuery(
        "SELECT id FROM invoices WHERE id NOT GLOB '*[^0-9]*' "
        "ORDER BY CAST(id AS INTEGER) DESC LIMIT 1");

    int nextNumber;
    if (result.isNotEmpty) {
      final lastNumberStr = result.first['id'] as String;
      final numericPart =
          int.tryParse(lastNumberStr.replaceAll(RegExp(r'\D'), ''));
      nextNumber = (numericPart != null) ? numericPart + 1 : 1;
    } else {
      final startStr = await SettingsService.getSetting(SettingKey.invoiceStartingNumber);
      nextNumber = int.tryParse(startStr ?? '') ?? 1;
      if (nextNumber < 1) nextNumber = 1;
    }

    return nextNumber.toString().padLeft(8, '0');
  }

  /// Generates the next **display** number for [type] ('Invoice' |
  /// 'Quotation' | 'Receipt') — each type has its own independent sequence.
  /// This is separate from `id` (the PK, always global) and is stored in the
  /// `invoice_number` column purely for display.
  ///
  /// Derived from existing rows rather than a persisted counter: takes the
  /// max of the legacy `id` sequence (pre-migration rows, shared across all
  /// types) and the new `invoice_number` column (post-migration, per-type)
  /// for this type, so upgrading preserves numbering continuity for existing
  /// customers without any data migration.
  // ─────────────────────────────────────────────
  // Invoice number allocation (M4)
  // ─────────────────────────────────────────────
  //
  // The number the UI pre-generates (via [generateNextInvoiceNumber] /
  // [peekNextInvoiceNumber]) is display-only. The authoritative number is
  // allocated from the SAME transaction as the insert by
  // [generateNextInvoiceNumberTxn], so two inserts racing in separate
  // transactions can never be handed the same number — SQLite serializes
  // the writers and the second transaction sees the first one's row.
  // The unique index on (type, invoice_number) (v65) is the backstop: if
  // an insert ever hits it, the constraint error surfaces instead of a
  // silent duplicate.

  static int _parseInvoiceNumber(Object? value) {
    if (value == null) return 0;
    return int.tryParse(value.toString().replaceAll(RegExp(r'\D'), '')) ?? 0;
  }

  static String _deriveNextNumber({
    required int fromId,
    required int fromNum,
    required String type,
    String? startStr,
  }) {
    int nextNumber;
    if (fromNum > 0) {
      // Authoritative: this type already has real invoice_number rows.
      nextNumber = fromNum + 1;
    } else if (fromId > 0) {
      // Legacy fallback: pre-migration rows of this type exist with an id
      // but no invoice_number yet.
      nextNumber = fromId + 1;
    } else if (type.toLowerCase() == 'invoice') {
      nextNumber = int.tryParse(startStr ?? '') ?? 1;
      if (nextNumber < 1) nextNumber = 1;
    } else {
      nextNumber = 1;
    }
    return nextNumber.toString().padLeft(8, '0');
  }

  static Future<String> generateNextInvoiceNumber(String type) async {
    final db = await dbHelper.database;

    final idResult = await db.rawQuery(
        "SELECT id FROM invoices WHERE type = ? AND is_draft = 0 ORDER BY id DESC LIMIT 1",
        [type]);
    final numResult = await db.rawQuery(
        "SELECT invoice_number FROM invoices WHERE type = ? AND invoice_number IS NOT NULL ORDER BY invoice_number DESC LIMIT 1",
        [type]);

    int fromId = 0;
    if (idResult.isNotEmpty) {
      fromId = _parseInvoiceNumber(idResult.first['id']);
    }
    int fromNum = 0;
    if (numResult.isNotEmpty) {
      fromNum = _parseInvoiceNumber(numResult.first['invoice_number']);
    }

    String? startStr;
    if (fromNum == 0 && fromId == 0 && type.toLowerCase() == 'invoice') {
      startStr =
          await SettingsService.getSetting(SettingKey.invoiceStartingNumber);
    }
    return _deriveNextNumber(
        fromId: fromId, fromNum: fromNum, type: type, startStr: startStr);
  }

  /// Transaction-aware [generateNextInvoiceNumber]. Reads the settings row
  /// through [txn] (never [SettingsService], which would open a second
  /// connection on the same database while this transaction is running).
  static Future<String> generateNextInvoiceNumberTxn(
      Transaction txn, String type) async {
    final idResult = await txn.rawQuery(
        "SELECT id FROM invoices WHERE type = ? AND is_draft = 0 ORDER BY id DESC LIMIT 1",
        [type]);
    final numResult = await txn.rawQuery(
        "SELECT invoice_number FROM invoices WHERE type = ? AND invoice_number IS NOT NULL ORDER BY invoice_number DESC LIMIT 1",
        [type]);

    int fromId = 0;
    if (idResult.isNotEmpty) {
      fromId = _parseInvoiceNumber(idResult.first['id']);
    }
    int fromNum = 0;
    if (numResult.isNotEmpty) {
      fromNum = _parseInvoiceNumber(numResult.first['invoice_number']);
    }

    String? startStr;
    if (fromNum == 0 && fromId == 0 && type.toLowerCase() == 'invoice') {
      final startRows = await txn.query(
        'settings',
        columns: ['value'],
        where: 'key = ?',
        whereArgs: [SettingKey.invoiceStartingNumber.key],
      );
      startStr =
          startRows.isNotEmpty ? startRows.first['value'] as String? : null;
    }
    return _deriveNextNumber(
        fromId: fromId, fromNum: fromNum, type: type, startStr: startStr);
  }

  /// Custom invoice numbers are display-only (shown in the PDF when
  /// hideInvoiceNumber is true), but they must still be unique per type —
  /// two invoices showing the same display number is the same confusion
  /// as two sharing invoice_number. Checked inside the caller's
  /// transaction; [excludeId] skips the row being updated.
  static Future<void> checkCustomNumberUniqueTxn(
    Transaction txn, {
    required String type,
    required String? customNumber,
    String? excludeId,
  }) async {
    final custom = customNumber?.trim();
    if (custom == null || custom.isEmpty) return;
    final where = excludeId == null
        ? 'type = ? AND custom_invoice_number = ?'
        : 'type = ? AND custom_invoice_number = ? AND id != ?';
    final args = excludeId == null
        ? <Object?>[type, custom]
        : <Object?>[type, custom, excludeId];
    final clash = await txn.query(
      'invoices',
      columns: ['id'],
      where: where,
      whereArgs: args,
      limit: 1,
    );
    if (clash.isNotEmpty) {
      throw StateError(
        'Another $type already uses custom invoice number "$custom". '
        'Choose a different custom number.',
      );
    }
  }

  /// Validates the custom number and allocates the authoritative invoice
  /// number for a NEW invoice row, both inside [txn]. Returns the assigned
  /// number — the caller must save it, not the UI's pre-generated one.
  static Future<String> allocateNumberForInsertTxn(
      Transaction txn, Invoice invoice) async {
    await checkCustomNumberUniqueTxn(
      txn,
      type: invoice.type,
      customNumber: invoice.customInvoiceNumber,
    );
    return generateNextInvoiceNumberTxn(txn, invoice.type);
  }
}
