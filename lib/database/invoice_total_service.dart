import 'package:sqflite/sqflite.dart';

import 'package:invoiso/common/common.dart';
import 'package:invoiso/domain/invoice_totals_calculator.dart';
import 'package:invoiso/models/additional_cost.dart';

/// `invoices.total_amount` (v67, Issues.md #155): the invoice total, kept so
/// lists, balances and reports don't add up every line again.
class InvoiceTotalService {
  /// Calculates the total from the saved rows and stores it — for
  /// [invoiceId], or for every invoice (trashed and drafts too). Call it in
  /// the transaction that wrote the rows.
  static Future<void> store(DatabaseExecutor ex, {String? invoiceId}) async {
    const chunk = 500;
    var after = -1; // rowid
    while (true) {
      final invoices = await ex.query(
        'invoices',
        columns: [
          'rowid AS row_no',
          'id',
          'tax_rate',
          'tax_mode',
          'additional_costs',
          'invoice_discount_type',
          'invoice_discount_value',
        ],
        where: invoiceId == null ? 'rowid > ?' : 'id = ?',
        whereArgs: [invoiceId ?? after],
        orderBy: 'rowid',
        limit: chunk,
      );
      if (invoices.isEmpty) return;
      final items = await ex.rawQuery(
        'SELECT * FROM invoice_items WHERE invoice_id IN '
        '(${List.filled(invoices.length, '?').join(',')}) ORDER BY rowid',
        [for (final i in invoices) i['id']],
      );
      final itemsByInvoice = <Object?, List<Map<String, Object?>>>{};
      for (final r in items) {
        (itemsByInvoice[r['invoice_id']] ??= []).add(r);
      }
      final batch = ex.batch();
      for (final i in invoices) {
        batch.update('invoices',
            {'total_amount': _total(i, itemsByInvoice[i['id']] ?? const [])},
            where: 'rowid = ?', whereArgs: [i['row_no']]);
      }
      await batch.commit(noResult: true);
      if (invoiceId != null || invoices.length < chunk) return;
      after = invoices.last['row_no'] as int;
    }
  }

  static double _total(Map<String, Object?> inv, List<Map<String, Object?>> items) {
    final taxMode = TaxModeExtension.fromKey(inv['tax_mode'] as String?);
    final taxRate = (inv['tax_rate'] as num?)?.toDouble() ?? 0.0;
    return InvoiceTotalsCalculator.totals(
      lines: items.map((r) => InvoiceTotalsCalculator.lineFromDbRow(r,
          taxMode: taxMode, globalTaxRatePercent: taxRate * 100)),
      taxMode: taxMode,
      globalTaxRate: taxRate,
      additionalCosts:
          AdditionalCost.listFromJson(inv['additional_costs'] as String?),
      invoiceDiscountType: InvoiceDiscountTypeExtension.fromKey(
          inv['invoice_discount_type'] as String?),
      invoiceDiscountValue:
          (inv['invoice_discount_value'] as num?)?.toDouble() ?? 0.0,
    ).total;
  }
}
