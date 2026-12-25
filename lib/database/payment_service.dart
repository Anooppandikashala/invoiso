import 'package:uuid/uuid.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/domain/invoice_calculator.dart';
import 'package:invoiso/domain/payment_receipt_numbers.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_payment.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/utils/app_date.dart';
import 'package:invoiso/utils/app_logger.dart';
import 'database_helper.dart';

const _tag = 'PaymentService';

class PaymentService {
  static final _dbHelper = DatabaseHelper();
  static const _uuid = Uuid();

  // L10 — service-layer payment validation. The UI dialogs validate too
  // (apply_payment_dialog 0 < n <= outstanding + ε; the create screen's
  // payment choice), but the service is the record of truth: any caller
  // that reaches here with a bad amount is refused, never silently
  // recorded. Overpayments are rejected, not auto-converted to customer
  // credit — that would change money behaviour beyond validation.
  static void _checkPaymentPositive(double amountPaid, String invoiceId) {
    if (amountPaid <= 0) {
      throw StateError(
        'Payment amount must be greater than zero (invoice $invoiceId).',
      );
    }
  }

  static void _checkPaymentNotOverpaid({
    required double amountPaid,
    required double previouslyPaid,
    required double total,
    required String invoiceId,
  }) {
    if (previouslyPaid + amountPaid >
        total + InvoiceCalculator.moneyEpsilon) {
      final outstanding =
          InvoiceCalculator.outstanding(total: total, paid: previouslyPaid);
      throw StateError(
        'Payment of $amountPaid exceeds the outstanding balance of '
        '$outstanding for invoice $invoiceId.',
      );
    }
  }

  // ─────────────────────────────────────────────
  // Add a payment — all snapshot fields computed inside a transaction.
  // Returns the fully populated InvoicePayment that was persisted.
  static Future<InvoicePayment> addPayment({
    required Invoice invoice,
    required double amountPaid,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
  }) async {
    // A draft isn't a committed sale — it takes money once finalized.
    if (invoice.isDraft) {
      throw StateError('Draft ${invoice.id} cannot take payments; finalize it first');
    }
    _checkPaymentPositive(amountPaid, invoice.id);
    final db = await _dbHelper.database;
    late InvoicePayment saved;

    await db.transaction((txn) async {
      // 1. Snapshot: total already paid before this installment
      final sumResult = await txn.rawQuery(
        'SELECT COALESCE(SUM(amount_paid), 0.0) AS total FROM invoice_payments WHERE invoice_id = ?',
        [invoice.id],
      );
      final previouslyPaid = (sumResult.first['total'] as num).toDouble();

      // L10: refuse an overpayment against the DB truth, not the model's
      // possibly stale amountPaid.
      _checkPaymentNotOverpaid(
        amountPaid: amountPaid,
        previouslyPaid: previouslyPaid,
        total: invoice.total,
        invoiceId: invoice.id,
      );

      // 2. Determine next receipt suffix using MAX to avoid reuse after deletions
      final suffixResult = await txn.rawQuery(
        'SELECT receipt_number FROM invoice_payments WHERE invoice_id = ?',
        [invoice.id],
      );
      final receiptNumber = PaymentReceiptNumbers.nextReceiptNumber(
        invoiceId: invoice.id,
        existingReceiptNumbers:
            suffixResult.map((row) => row['receipt_number'] as String?),
      );

      // 3. Compute tax portion proportionally
      final taxAmountPaid = invoice.total > 0
          ? (amountPaid * (invoice.tax / invoice.total))
          : 0.0;

      // 4. Snapshot: balance remaining after this installment
      final balanceAfter = InvoiceCalculator.outstanding(
        total: invoice.total,
        paid: previouslyPaid + amountPaid,
      );

      saved = InvoicePayment(
        id: _uuid.v4(),
        invoiceId: invoice.id,
        invoiceNumber: invoice.invoiceNumber ?? invoice.id,
        receiptNumber: receiptNumber,
        amountPaid: amountPaid,
        taxAmountPaid: taxAmountPaid,
        previouslyPaid: previouslyPaid,
        balanceAfter: balanceAfter,
        datePaid: datePaid,
        paymentMethod: paymentMethod,
        notes: notes,
      );

      await txn.insert('invoice_payments', saved.toMap());
      AppLogger.d(_tag, 'Payment added: ${saved.receiptNumber} — ₹$amountPaid');
    });

    return saved;
  }

  // ─────────────────────────────────────────────
  // Batch mark-as-paid: single DB transaction for N invoices.
  // Skips invoices that are already paid within the standard money tolerance.
  static Future<int> addPaymentBatch({
    required List<Invoice> invoices,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
  }) async {
    final db = await _dbHelper.database;
    int count = 0;
    await db.transaction((txn) async {
      for (final invoice in invoices) {
        if (invoice.isDraft) continue;
        final amountPaid = invoice.outstandingBalance;
        if (amountPaid <= InvoiceCalculator.moneyEpsilon) continue;

        // L10: the batch amount comes from the model's outstanding, which
        // may be stale (a payment recorded since the list loaded) — check
        // it against the DB truth, and snapshot previouslyPaid from the DB
        // too. An overpayment refuses the whole batch (one transaction),
        // it is never silently recorded.
        final sumResult = await txn.rawQuery(
          'SELECT COALESCE(SUM(amount_paid), 0.0) AS total FROM invoice_payments WHERE invoice_id = ?',
          [invoice.id],
        );
        final previouslyPaid = (sumResult.first['total'] as num).toDouble();
        _checkPaymentNotOverpaid(
          amountPaid: amountPaid,
          previouslyPaid: previouslyPaid,
          total: invoice.total,
          invoiceId: invoice.id,
        );

        final suffixResult = await txn.rawQuery(
          'SELECT receipt_number FROM invoice_payments WHERE invoice_id = ?',
          [invoice.id],
        );
        final receiptNumber = PaymentReceiptNumbers.nextReceiptNumber(
          invoiceId: invoice.id,
          existingReceiptNumbers:
              suffixResult.map((row) => row['receipt_number'] as String?),
        );

        final taxAmountPaid = invoice.total > 0
            ? (amountPaid * (invoice.tax / invoice.total))
            : 0.0;

        final payment = InvoicePayment(
          id: _uuid.v4(),
          invoiceId: invoice.id,
          invoiceNumber: invoice.invoiceNumber ?? invoice.id,
          receiptNumber: receiptNumber,
          amountPaid: amountPaid,
          taxAmountPaid: taxAmountPaid,
          previouslyPaid: previouslyPaid,
          balanceAfter: 0.0,
          datePaid: datePaid,
          paymentMethod: paymentMethod,
          notes: notes,
        );

        await txn.insert('invoice_payments', payment.toMap());
        count++;
      }
    });
    AppLogger.d(_tag, 'Batch payment: $count invoice(s) marked as paid.');
    return count;
  }

  // ─────────────────────────────────────────────
  // Apply one payment split across multiple invoices (e.g. FIFO-allocated
  // against a customer's oldest open invoices). Amounts are decided by the
  // caller; this only persists them, one InvoicePayment per invoice with a
  // positive amount, snapshotting previouslyPaid/balanceAfter per invoice
  // the same way addPayment does.
  static Future<List<InvoicePayment>> applyPaymentAcrossInvoices({
    required List<({Invoice invoice, double amount})> allocations,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
  }) async {
    final db = await _dbHelper.database;
    final saved = <InvoicePayment>[];
    await db.transaction((txn) async {
      for (final a in allocations) {
        final invoice = a.invoice;
        final amountPaid = a.amount;
        // L10: a negative allocation is never legitimate. A zero one is
        // still a no-op skip (the split dialog only sends positive rows,
        // but a caller may pass an empty row for an invoice it isn't
        // paying); an over-outstanding one throws below.
        if (amountPaid < 0) {
          _checkPaymentPositive(amountPaid, invoice.id);
        }
        if (amountPaid <= InvoiceCalculator.moneyEpsilon) continue;

        final sumResult = await txn.rawQuery(
          'SELECT COALESCE(SUM(amount_paid), 0.0) AS total FROM invoice_payments WHERE invoice_id = ?',
          [invoice.id],
        );
        final previouslyPaid = (sumResult.first['total'] as num).toDouble();

        _checkPaymentNotOverpaid(
          amountPaid: amountPaid,
          previouslyPaid: previouslyPaid,
          total: invoice.total,
          invoiceId: invoice.id,
        );

        final suffixResult = await txn.rawQuery(
          'SELECT receipt_number FROM invoice_payments WHERE invoice_id = ?',
          [invoice.id],
        );
        final receiptNumber = PaymentReceiptNumbers.nextReceiptNumber(
          invoiceId: invoice.id,
          existingReceiptNumbers:
              suffixResult.map((row) => row['receipt_number'] as String?),
        );

        final taxAmountPaid = invoice.total > 0
            ? (amountPaid * (invoice.tax / invoice.total))
            : 0.0;

        final balanceAfter = InvoiceCalculator.outstanding(
          total: invoice.total,
          paid: previouslyPaid + amountPaid,
        );

        final payment = InvoicePayment(
          id: _uuid.v4(),
          invoiceId: invoice.id,
          invoiceNumber: invoice.invoiceNumber ?? invoice.id,
          receiptNumber: receiptNumber,
          amountPaid: amountPaid,
          taxAmountPaid: taxAmountPaid,
          previouslyPaid: previouslyPaid,
          balanceAfter: balanceAfter,
          datePaid: datePaid,
          paymentMethod: paymentMethod,
          notes: notes,
        );

        await txn.insert('invoice_payments', payment.toMap());
        saved.add(payment);
      }
    });
    AppLogger.d(_tag, 'Applied payment across ${saved.length} invoice(s).');
    return saved;
  }

  // ─────────────────────────────────────────────
  // Fetch all payments for an invoice, oldest first
  static Future<List<InvoicePayment>> getPaymentsForInvoice(
      String invoiceId) async {
    final db = await _dbHelper.database;
    final rows = await db.query(
      'invoice_payments',
      where: 'invoice_id = ?',
      whereArgs: [invoiceId],
      orderBy: 'date_paid ASC, rowid ASC',
    );
    return rows.map(InvoicePayment.fromMap).toList();
  }

  // ─────────────────────────────────────────────
  // Aggregate: total amount paid for an invoice
  static Future<double> getTotalPaidForInvoice(String invoiceId) async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery(
      'SELECT COALESCE(SUM(amount_paid), 0.0) AS total FROM invoice_payments WHERE invoice_id = ?',
      [invoiceId],
    );
    return (result.first['total'] as num).toDouble();
  }

  // ─────────────────────────────────────────────
  // Batch fetch: map of invoiceId → totalPaid for a list of invoice IDs.
  // Used by the list view to avoid N+1 queries.
  static Future<Map<String, double>> getTotalPaidBatch(
      List<String> invoiceIds) async {
    if (invoiceIds.isEmpty) return {};
    final db = await _dbHelper.database;
    final rows = await queryInChunks(
      invoiceIds,
      (chunk, placeholders) => db.rawQuery(
        'SELECT invoice_id, COALESCE(SUM(amount_paid), 0.0) AS total '
        'FROM invoice_payments '
        'WHERE invoice_id IN ($placeholders) '
        'GROUP BY invoice_id',
        chunk,
      ),
    );
    return {
      for (final row in rows)
        row['invoice_id'] as String: (row['total'] as num).toDouble()
    };
  }

  /// Closes the whole remaining balance of [invoice] as bad debt: one
  /// [badDebtPaymentMethod] row, [reason] in its notes. Not money received —
  /// reports leave it out of every collected figure. Refused on a draft,
  /// a declined invoice or one with nothing outstanding. Admin only
  /// (M2 service-layer check, same as [deletePayment]).
  static Future<InvoicePayment> writeOff({
    required Invoice invoice,
    required DateTime date,
    String? reason,
    required User actingUser,
  }) async {
    if (!actingUser.isAdmin()) {
      throw StateError('Admin only');
    }
    if (invoice.status == 'declined') {
      throw StateError('Declined ${invoice.id} cannot be written off');
    }
    final outstanding = InvoiceCalculator.outstanding(
        total: invoice.total, paid: await getTotalPaidForInvoice(invoice.id));
    if (outstanding <= InvoiceCalculator.moneyEpsilon) {
      throw StateError('${invoice.id} has no balance to write off');
    }
    final trimmed = reason?.trim() ?? '';
    return addPayment(
      invoice: invoice,
      amountPaid: outstanding,
      datePaid: date,
      paymentMethod: badDebtPaymentMethod,
      notes: trimmed.isEmpty ? null : trimmed,
    );
  }

  // ─────────────────────────────────────────────
  // Delete a single payment (admin action — hard delete). Phase-1
  // service-layer admin check (M2): throws [StateError] for a non-admin
  // actor before touching the database. The UI gate stays in place as well.
  //
  // L9 audit trail: the row being deleted is read first and an audit row is
  // written to payment_deletes (who/when/amount/receipt) in the SAME
  // transaction as the delete, so the audit row and the delete can never
  // half-happen. Not a soft delete: soft-deleting would change every
  // outstanding/paid aggregation that reads invoice_payments.
  static Future<void> deletePayment(
    String paymentId, {
    required User actingUser,
  }) async {
    if (!actingUser.isAdmin()) {
      throw StateError('Admin only');
    }
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      final rows = await txn.query(
        'invoice_payments',
        where: 'id = ?',
        whereArgs: [paymentId],
        limit: 1,
      );
      if (rows.isEmpty) {
        AppLogger.d(_tag, 'Payment delete skipped: $paymentId not found');
        return;
      }
      final row = rows.first;
      await txn.insert('payment_deletes', {
        'id': _uuid.v4(),
        'payment_id': row['id'],
        'invoice_id': row['invoice_id'],
        'amount_paid': row['amount_paid'],
        'receipt_number': row['receipt_number'],
        'deleted_by_user_id': actingUser.id,
        'deleted_at': DateTime.now().toIso8601String(),
      });
      await txn.delete(
        'invoice_payments',
        where: 'id = ?',
        whereArgs: [paymentId],
      );
    });
    AppLogger.d(_tag, 'Payment deleted: $paymentId');
  }

  // ─────────────────────────────────────────────
  // Reporting: all payments in a date range
  static Future<List<InvoicePayment>> getAllPaymentsBetween(
      DateTime from, DateTime to) async {
    final db = await _dbHelper.database;
    final rows = await db.query(
      'invoice_payments',
      where: 'date_paid >= ? AND date_paid <= ?',
      whereArgs: [
        AppDate.dateKey(from),
        AppDate.dateKey(to),
      ],
      orderBy: 'date_paid ASC',
    );
    return rows.map(InvoicePayment.fromMap).toList();
  }

  // Reporting: total tax collected in a date range
  static Future<double> getTaxPaidBetween(DateTime from, DateTime to) async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery(
      'SELECT COALESCE(SUM(tax_amount_paid), 0.0) AS total '
      'FROM invoice_payments '
      'WHERE date_paid >= ? AND date_paid <= ?',
      [
        AppDate.dateKey(from),
        AppDate.dateKey(to),
      ],
    );
    return (result.first['total'] as num).toDouble();
  }
}
