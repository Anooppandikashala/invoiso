import 'dart:typed_data';
import 'package:intl/intl.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/services/pdf/pdf_report_header.dart';
import 'package:invoiso/services/pdf/pdf_table_widths.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/common/gst_utils.dart';
import 'package:invoiso/domain/customer_identity.dart';
import 'package:invoiso/domain/invoice_calculator.dart';
import 'package:invoiso/domain/invoice_totals_calculator.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/cash_ledger_entry.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/utils/app_date.dart';
import 'package:invoiso/utils/formatters.dart';
import 'package:invoiso/models/report_models.dart';
import 'package:invoiso/services/pdf/pdf_font_service.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:invoiso/common/constants.dart';
import 'package:invoiso/utils/stock_qty.dart';
export 'package:invoiso/models/report_models.dart';

// ─── Internal row ─────────────────────────────────────────────────────────────

class _InvRow {
  final String id;
  final String number; // shown to the user; [id] is internal
  final String customerKey;
  final String customerName;
  final String date;
  final String? dueDate;
  final double total;
  final double paid; // money received (write-offs left out)
  final double writtenOff; // bad-debt write-offs
  final double outstanding;
  // Tax-exclusive product revenue after the invoice-level discount (its
  // net-subtotal share), and cost of goods sold — for profit reporting.
  // Null unless loaded with `profit: true`.
  final double? _netRevenue;
  final double? _cogs;
  double get netRevenue => _netRevenue!;
  double get cogs => _cogs!;
  final String currencyCode;
  final String currencySymbol;

  const _InvRow({
    required this.id,
    required this.number,
    required this.customerKey,
    required this.customerName,
    required this.date,
    this.dueDate,
    required this.total,
    required this.paid,
    this.writtenOff = 0.0,
    required this.outstanding,
    required double? netRevenue,
    required double? cogs,
    required this.currencyCode,
    required this.currencySymbol,
  })  : _netRevenue = netRevenue,
        _cogs = cogs;
}

class _StatementLineDraft {
  final String date;
  final int order;
  final String type;
  final String reference;
  final String description;
  final double debit;
  final double credit;

  const _StatementLineDraft({
    required this.date,
    required this.order,
    required this.type,
    required this.reference,
    required this.description,
    required this.debit,
    required this.credit,
  });
}

// ─── Service ───────────────────────────────────────────────────────────────────

class ReportService {
  static final _db = DatabaseHelper();
  static const _invoiceItemNetSql = 'CASE WHEN ii.discount_is_percent = 1 '
      'THEN COALESCE(ii.unit_price, ii.product_price) * ii.quantity '
      '* (1 - ii.discount / 100.0) + COALESCE(ii.extra_cost, 0) '
      'WHEN ii.discount_per_unit = 1 '
      'THEN (COALESCE(ii.unit_price, ii.product_price) - ii.discount) * ii.quantity '
      '+ COALESCE(ii.extra_cost, 0) '
      'ELSE COALESCE(ii.unit_price, ii.product_price) * ii.quantity '
      '- ii.discount + COALESCE(ii.extra_cost, 0) END';
  static const _invoiceItemDiscountSql = 'CASE WHEN ii.discount_is_percent = 1 '
      'THEN COALESCE(ii.unit_price, ii.product_price) * ii.quantity * ii.discount / 100.0 '
      'WHEN ii.discount_per_unit = 1 '
      'THEN ii.discount * ii.quantity ELSE ii.discount END';
  // Revenue basis for P&L/dashboard: backs out embedded tax for
  // tax-inclusive-priced items so "revenue" stays a tax-exclusive figure,
  // matching the sales tax report and invoice subtotal. Only applies in
  // per-item tax mode — global-mode invoices never derive tax from
  // per-product rates, so the stored product tax rate isn't part of that
  // invoice's actual tax calc.
  static const _invoiceItemTaxableNetSql =
      "CASE WHEN i.tax_mode = 'per_item' AND ii.product_price_includes_tax = 1 "
      'AND ii.product_tax_rate > 0 '
      'THEN ($_invoiceItemNetSql) / (1 + ii.product_tax_rate / 100.0) '
      'ELSE $_invoiceItemNetSql END';

  // ── Batch loader: stored invoice totals + payments (no N+1). [profit] also
  // loads the lines, for net revenue and cost of goods. ─────────────────────

  static Future<List<_InvRow>> _loadRows({
    String type = 'Invoice',
    DateTime? from,
    DateTime? to,
    String? currencyCode,
    String? customerKey,
    (DateTime, DateTime)? writtenOffBetween, // only bills written off then
    bool profit = false,
  }) async {
    final db = await _db.database;

    final sb = StringBuffer(
        "type = ? AND deleted_at IS NULL AND is_draft = 0 AND (status IS NULL OR status != 'declined')");
    final args = <dynamic>[type];
    if (from != null) {
      sb.write(' AND date >= ?');
      args.add(AppDate.dateKeyStart(from));
    }
    if (to != null) {
      sb.write(' AND date <= ?');
      args.add(AppDate.dateKeyEnd(to));
    }
    if (currencyCode != null) {
      sb.write(' AND (currency_code = ? OR currency_code IS NULL)');
      args.add(currencyCode);
    }
    if (customerKey != null) {
      sb.write(" AND COALESCE(NULLIF(customer_id, ''), customer_name) = ?");
      args.add(customerKey);
    }
    if (writtenOffBetween != null) {
      sb.write(' AND id IN (SELECT invoice_id FROM invoice_payments '
          'WHERE payment_method = ? AND date_paid >= ? AND date_paid <= ?)');
      args.addAll([
        badDebtPaymentMethod,
        AppDate.dateKey(writtenOffBetween.$1),
        AppDate.dateKeyEnd(writtenOffBetween.$2),
      ]);
    }

    final invRows = await db.query(
      'invoices',
      columns: [
        'id',
        'invoice_number',
        'customer_id',
        'customer_name',
        'date',
        'due_date',
        'total_amount',
        'tax_rate',
        'tax_mode',
        'additional_costs',
        'invoice_discount_type',
        'invoice_discount_value',
        'currency_code',
        'currency_symbol',
      ],
      where: sb.toString(),
      whereArgs: args,
      orderBy: 'id',
    );
    if (invRows.isEmpty) return [];

    // Subquery instead of one `?` per id — see Issues.md #36.
    final invSubquery = '(SELECT id FROM invoices WHERE $sb)';

    final itemRows = !profit
        ? const <Map<String, Object?>>[]
        : await db.rawQuery(
            'SELECT invoice_id, quantity, unit_price, product_price, discount, '
            'discount_per_unit, discount_is_percent, extra_cost, product_tax_rate, product_price_includes_tax, '
            'product_purchase_price '
            'FROM invoice_items WHERE invoice_id IN $invSubquery',
            args,
          );

    final payRows = await db.rawQuery(
      'SELECT invoice_id, '
      "COALESCE(SUM(CASE WHEN payment_method = '$badDebtPaymentMethod' "
      'THEN 0 ELSE amount_paid END), 0.0) AS paid, '
      "COALESCE(SUM(CASE WHEN payment_method = '$badDebtPaymentMethod' "
      'THEN amount_paid ELSE 0 END), 0.0) AS written_off '
      'FROM invoice_payments WHERE invoice_id IN $invSubquery '
      'GROUP BY invoice_id',
      args,
    );

    final itemsByInv = <String, List<Map<String, dynamic>>>{};
    for (final r in itemRows) {
      (itemsByInv[r['invoice_id'] as String] ??= [])
          .add(r as Map<String, dynamic>);
    }

    final paidByInv = <String, double>{
      for (final r in payRows)
        r['invoice_id'] as String: (r['paid'] as num).toDouble()
    };
    final writtenOffByInv = <String, double>{
      for (final r in payRows)
        r['invoice_id'] as String: (r['written_off'] as num).toDouble()
    };

    return invRows.map((inv) {
      final id = inv['id'] as String;
      final paid = paidByInv[id] ?? 0.0;
      final writtenOff = writtenOffByInv[id] ?? 0.0;

      final total = (inv['total_amount'] as num).toDouble();
      final outstanding = InvoiceCalculator.outstanding(
          total: total, paid: paid + writtenOff);
      final sums = profit ? _profitParts(inv, itemsByInv[id] ?? []) : null;

      return _InvRow(
        id: id,
        number: inv['invoice_number'] as String? ?? id,
        customerKey: CustomerIdentity.key(
          id: inv['customer_id'] as String?,
          name: inv['customer_name'] as String?,
        ),
        customerName:
            CustomerIdentity.displayName(inv['customer_name'] as String?),
        date: inv['date'] as String? ?? '',
        dueDate: inv['due_date'] as String?,
        total: total,
        paid: paid,
        writtenOff: writtenOff,
        outstanding: outstanding,
        netRevenue: sums?.netRevenue,
        cogs: sums?.cogs,
        currencyCode: inv['currency_code'] as String? ?? 'INR',
        currencySymbol: inv['currency_symbol'] as String? ?? 'Rs.',
      );
    }).toList();
  }

  /// Net product revenue and cost of goods of one invoice, from its lines.
  static ({double netRevenue, double cogs}) _profitParts(
      Map<String, Object?> inv, List<Map<String, dynamic>> items) {
    final taxMode = TaxModeExtension.fromKey(inv['tax_mode'] as String?);
    final taxRate = (inv['tax_rate'] as num?)?.toDouble() ?? 0.0;
    final totals = InvoiceTotalsCalculator.totals(
      lines: items.map((r) => InvoiceTotalsCalculator.lineFromDbRow(r,
          taxMode: taxMode, globalTaxRatePercent: taxRate * 100)),
      taxMode: taxMode,
      globalTaxRate: taxRate,
      globalTaxRateFormat: TaxRateFormat.fraction,
      additionalCosts:
          AdditionalCost.listFromJson(inv['additional_costs'] as String?),
      invoiceDiscountType: InvoiceDiscountTypeExtension.fromKey(
          inv['invoice_discount_type'] as String?),
      invoiceDiscountValue:
          (inv['invoice_discount_value'] as num?)?.toDouble() ?? 0.0,
    );

    // Invoice-level discount applies to the whole pre-discount total; give
    // the tax-exclusive product-revenue portion its proportional share so
    // profit stays consistent with `billed`.
    final netRevenue = totals.preDiscountTotal <= 0
        ? totals.subtotal
        : totals.subtotal -
            totals.invoiceDiscountAmount *
                (totals.subtotal / totals.preDiscountTotal);
    final cogs = items.fold<double>(
        0.0,
        (s, r) =>
            s +
            (((r['quantity'] as num?)?.toDouble() ?? 0.0) *
                ((r['product_purchase_price'] as num?)?.toDouble() ?? 0.0)));
    return (netRevenue: netRevenue, cogs: cogs);
  }

  // ── Return adjustments (shared by the money reports) ───────────────────────

  /// Period totals for credit notes (to subtract) and debit notes (to add).
  /// Same date/currency filters as [_loadRows]. Refunds are in
  /// [getCollections].
  static Future<
      ({
        double cnTotal,
        double cnMargin,
        double dnTotal,
        double dnMargin,
        double dnPaid,
      })> _returnAdjustments(DateTime from, DateTime to,
      {String? currencyCode}) async {
    final cn = await _loadRows(
        type: 'Credit Note', from: from, to: to, currencyCode: currencyCode, profit: true);
    final dn = await _loadRows(
        type: 'Debit Note', from: from, to: to, currencyCode: currencyCode, profit: true);
    double cnTotal = 0, cnMargin = 0, dnTotal = 0, dnMargin = 0, dnPaid = 0;
    for (final r in cn) {
      cnTotal += r.total;
      cnMargin += r.netRevenue - r.cogs;
    }
    for (final r in dn) {
      dnTotal += r.total;
      dnMargin += r.netRevenue - r.cogs;
      dnPaid += r.paid;
    }

    return (
      cnTotal: cnTotal,
      cnMargin: cnMargin,
      dnTotal: dnTotal,
      dnMargin: dnMargin,
      dnPaid: dnPaid,
    );
  }

  // ── 0. Collections (money received, payment-date basis) ───────────────────

  /// Payment methods that settle a balance without money coming in — left
  /// out of every "collected" figure.
  static const nonCashPaymentMethods = [
    'Credit Note',
    'Customer Credit',
    badDebtPaymentMethod,
  ];

  /// Payments ([invoice_payments] `ip` joined to [invoices] `i`) that are real
  /// money received on a live sale document.
  static final String _cashReceiptSql =
      "i.deleted_at IS NULL AND i.is_draft = 0 "
      "AND i.type IN ('Invoice', 'Debit Note') "
      "AND (i.status IS NULL OR i.status != 'declined') "
      "AND (ip.payment_method IS NULL OR ip.payment_method NOT IN "
      "(${nonCashPaymentMethods.map((m) => "'$m'").join(', ')})) ";

  /// Payments received and refunds paid out in [from]..[to], each by its own
  /// date — not the bill's. Payment / refund dates are stored as yyyy-MM-dd,
  /// so the lower bound is the bare day key (a `T00:00` key would skip [from]).
  /// Shared by the Collections report, Revenue "Collected" and the monthly
  /// trend, so all three agree.
  static Future<Collections> getCollections(DateTime from, DateTime to,
      {String? currencyCode}) async {
    final db = await _db.database;
    final cc = currencyCode != null
        ? 'AND (i.currency_code = ? OR i.currency_code IS NULL) '
        : '';
    final args = [
      AppDate.dateKey(from),
      AppDate.dateKeyEnd(to),
      if (currencyCode != null) currencyCode,
    ];
    final rows = await db.rawQuery(
      'SELECT ip.date_paid, ip.invoice_id, ip.invoice_number, '
      'ip.receipt_number, ip.amount_paid, ip.payment_method, '
      'i.date AS invoice_date, i.customer_name '
      'FROM invoice_payments ip JOIN invoices i ON i.id = ip.invoice_id '
      'WHERE $_cashReceiptSql'
      'AND ip.date_paid >= ? AND ip.date_paid <= ? $cc'
      'ORDER BY ip.date_paid, ip.rowid',
      args,
    );
    final refundRows = await db.rawQuery(
      'SELECT substr(r.date_refunded, 1, 10) AS d, '
      'COALESCE(SUM(r.amount), 0.0) AS s '
      'FROM refunds r JOIN invoices i ON i.id = r.credit_note_id '
      'WHERE i.deleted_at IS NULL '
      'AND r.date_refunded >= ? AND r.date_refunded <= ? $cc'
      'GROUP BY d',
      args,
    );
    String day(Object? v) {
      final s = v as String? ?? '';
      return s.length >= 10 ? s.substring(0, 10) : s;
    }

    return Collections(
      payments: [
        for (final r in rows)
          CollectionPayment(
            datePaid: day(r['date_paid']),
            invoiceId: r['invoice_id'] as String,
            invoiceNumber: r['invoice_number'] as String? ?? '',
            invoiceDate: day(r['invoice_date']),
            receiptNumber: r['receipt_number'] as String? ?? '',
            customerName: r['customer_name'] as String? ?? '',
            method: r['payment_method'] as String? ?? 'Other',
            amount: (r['amount_paid'] as num).toDouble(),
          ),
      ],
      refundsByDay: {
        for (final r in refundRows) r['d'] as String: (r['s'] as num).toDouble(),
      },
    );
  }

  /// Written Off report: bad-debt write-offs dated in the range (write-off
  /// date, not bill date), with each bill's total and what was paid on it.
  static Future<List<WriteOffRow>> getWriteOffs(DateTime from, DateTime to,
      {String? currencyCode}) async {
    final db = await _db.database;
    final cc = currencyCode != null
        ? 'AND (i.currency_code = ? OR i.currency_code IS NULL) '
        : '';
    final rows = await db.rawQuery(
      'SELECT ip.invoice_id, ip.date_paid, ip.amount_paid, ip.notes, '
      'ip.invoice_number, i.date AS invoice_date, i.customer_name, i.type '
      'FROM invoice_payments ip JOIN invoices i ON i.id = ip.invoice_id '
      'WHERE i.deleted_at IS NULL AND i.is_draft = 0 '
      "AND (i.status IS NULL OR i.status != 'declined') "
      'AND ip.payment_method = ? AND ip.date_paid >= ? AND ip.date_paid <= ? '
      '$cc'
      'ORDER BY ip.date_paid, ip.rowid',
      [
        badDebtPaymentMethod,
        AppDate.dateKey(from),
        AppDate.dateKeyEnd(to),
        if (currencyCode != null) currencyCode,
      ],
    );
    if (rows.isEmpty) return [];
    // Bill totals + paid, batched per document type (Invoice / Debit Note).
    final bills = <String, _InvRow>{
      for (final type in rows.map((r) => r['type'] as String).toSet())
        for (final b in await _loadRows(
            type: type,
            currencyCode: currencyCode,
            writtenOffBetween: (from, to)))
          b.id: b,
    };
    String day(Object? v) {
      final s = v as String? ?? '';
      return s.length >= 10 ? s.substring(0, 10) : s;
    }

    return [
      for (final r in rows)
        if (bills[r['invoice_id']] case final b?)
          WriteOffRow(
            date: day(r['date_paid']),
            invoiceId: b.id,
            invoiceNumber: r['invoice_number'] as String? ?? b.id,
            invoiceDate: day(r['invoice_date']),
            customerName: r['customer_name'] as String? ?? '',
            total: b.total,
            paid: b.paid,
            writtenOff: (r['amount_paid'] as num).toDouble(),
            reason: r['notes'] as String? ?? '',
          ),
    ];
  }

  // ── 1. Revenue KPIs ────────────────────────────────────────────────────────

  static Future<RevenueKpi> getRevenueSummary(DateTime from, DateTime to,
      {String? currencyCode}) async {
    final rows =
        await _loadRows(from: from, to: to, currencyCode: currencyCode, profit: true);
    final adj =
        await _returnAdjustments(from, to, currencyCode: currencyCode);
    final cash = await getCollections(from, to, currencyCode: currencyCode);
    if (rows.isEmpty &&
        adj.cnTotal == 0 &&
        adj.dnTotal == 0 &&
        cash.payments.isEmpty &&
        cash.refundsByDay.isEmpty) {
      return RevenueKpi.empty;
    }

    double billed = 0,
        outstanding = 0,
        profit = 0,
        realizedProfit = 0;
    for (final r in rows) {
      billed += r.total;
      outstanding += r.outstanding;
      final margin = r.netRevenue - r.cogs;
      profit += margin;
      final collectedRatio =
          r.total > 0 ? (r.paid / r.total).clamp(0.0, 1.0) : 0.0;
      realizedProfit += margin * collectedRatio;
    }

    // "Collected" is money received in the period, by payment date (bills of
    // any date), less refunds paid out — see [getCollections].
    var collected = cash.net;
    billed += adj.dnTotal - adj.cnTotal;
    if (collected < 0) collected = 0;
    profit += adj.dnMargin - adj.cnMargin;
    realizedProfit += adj.dnMargin - adj.cnMargin;

    final count = rows.length;
    return RevenueKpi(
      invoiceCount: count,
      billed: billed,
      collected: collected,
      outstanding: outstanding,
      avgInvoiceValue: count > 0 ? billed / count : 0,
      profit: profit,
      realizedProfit: realizedProfit,
    );
  }

  /// Count of sold line items in [from]..[to] with no purchase-price
  /// snapshot (0 or null) — i.e. sales made before purchase price was set on
  /// the product, or before this feature existed. Profit/margin figures are
  /// understated by this many items' worth of unknown cost.
  static Future<int> getMissingCostItemCount(DateTime from, DateTime to,
      {String? currencyCode}) async {
    final db = await _db.database;
    final f = AppDate.dateKeyStart(from);
    final t = AppDate.dateKeyEnd(to);
    final ccFilter = currencyCode != null
        ? 'AND (i.currency_code = ? OR i.currency_code IS NULL) '
        : '';
    final args = <Object?>[
      if (currencyCode != null) currencyCode,
      f,
      t,
    ];
    final rows = await db.rawQuery(
      "SELECT COUNT(*) AS cnt "
      "FROM invoice_items ii "
      "JOIN invoices i ON i.id = ii.invoice_id "
      "WHERE i.deleted_at IS NULL AND i.type = 'Invoice' "
      "AND i.is_draft = 0 "
      "AND (i.status IS NULL OR i.status != 'declined') "
      "AND (ii.product_purchase_price IS NULL OR ii.product_purchase_price = 0) "
      "$ccFilter"
      "AND i.date >= ? AND i.date <= ?",
      args,
    );
    return (rows.first['cnt'] as num?)?.toInt() ?? 0;
  }

  // ── 2. Monthly revenue trend ───────────────────────────────────────────────

  static Future<List<MonthlyPoint>> getMonthlyRevenueTrend(
      DateTime from, DateTime to,
      {String? currencyCode}) async {
    final rows =
        await _loadRows(from: from, to: to, currencyCode: currencyCode, profit: true);

    // Collected by payment month, less refunds by refund month — same source
    // as the Revenue KPI and the Collections report.
    final collectedByMonth = <String, double>{};
    for (final d in (await getCollections(from, to,
            currencyCode: currencyCode))
        .days) {
      final m = d.date.substring(0, 7);
      collectedByMonth[m] = (collectedByMonth[m] ?? 0) + d.net;
    }

    // Billed / net sales / COGS / outstanding / count grouped by invoice date
    final billedByMonth = <String, double>{};
    final netByMonth = <String, double>{};
    final cogsByMonth = <String, double>{};
    final outstandingByMonth = <String, double>{};
    final countByMonth = <String, int>{};
    for (final r in rows) {
      if (r.date.length < 7) continue;
      final m = r.date.substring(0, 7);
      billedByMonth[m] = (billedByMonth[m] ?? 0) + r.total;
      netByMonth[m] = (netByMonth[m] ?? 0) + r.netRevenue;
      cogsByMonth[m] = (cogsByMonth[m] ?? 0) + r.cogs;
      outstandingByMonth[m] = (outstandingByMonth[m] ?? 0) + r.outstanding;
      countByMonth[m] = (countByMonth[m] ?? 0) + 1;
    }

    // Net off credit notes (−) and debit notes (+) by their own date.
    for (final entry in {'Credit Note': -1.0, 'Debit Note': 1.0}.entries) {
      final sign = entry.value;
      final noteRows = await _loadRows(
          type: entry.key, from: from, to: to, currencyCode: currencyCode, profit: true);
      for (final r in noteRows) {
        if (r.date.length < 7) continue;
        final m = r.date.substring(0, 7);
        billedByMonth[m] = (billedByMonth[m] ?? 0) + sign * r.total;
        netByMonth[m] = (netByMonth[m] ?? 0) + sign * r.netRevenue;
        cogsByMonth[m] = (cogsByMonth[m] ?? 0) + sign * r.cogs;
      }
    }

    final allMonths = {...billedByMonth.keys, ...collectedByMonth.keys}.toList()
      ..sort();

    return allMonths
        .map((m) => MonthlyPoint(
              month: m,
              billed: billedByMonth[m] ?? 0,
              collected: collectedByMonth[m] ?? 0,
              profit: (netByMonth[m] ?? 0) - (cogsByMonth[m] ?? 0),
              invoiceCount: countByMonth[m] ?? 0,
              netSales: netByMonth[m] ?? 0,
              cogs: cogsByMonth[m] ?? 0,
              outstanding: outstandingByMonth[m] ?? 0,
            ))
        .toList();
  }

  // ── 2b. Daily sales/profit trend ────────────────────────────────────────────

  static Future<List<DailyPoint>> getDailyRevenueTrend(
      DateTime from, DateTime to,
      {String? currencyCode}) async {
    final rows =
        await _loadRows(from: from, to: to, currencyCode: currencyCode, profit: true);

    // Sales = tax-exclusive product revenue after invoice discount; profit
    // subtracts COGS. Both keep the same basis as the Revenue-tab profit KPI.
    final countByDay = <String, int>{};
    final netByDay = <String, double>{};
    final cogsByDay = <String, double>{};
    for (final r in rows) {
      if (r.date.length < 10) continue;
      final d = r.date.substring(0, 10);
      countByDay[d] = (countByDay[d] ?? 0) + 1;
      netByDay[d] = (netByDay[d] ?? 0) + r.netRevenue;
      cogsByDay[d] = (cogsByDay[d] ?? 0) + r.cogs;
    }

    // Net off credit notes (−) and debit notes (+) by their own date.
    for (final entry in {'Credit Note': -1.0, 'Debit Note': 1.0}.entries) {
      final sign = entry.value;
      final noteRows = await _loadRows(
          type: entry.key, from: from, to: to, currencyCode: currencyCode, profit: true);
      for (final r in noteRows) {
        if (r.date.length < 10) continue;
        final d = r.date.substring(0, 10);
        netByDay[d] = (netByDay[d] ?? 0) + sign * r.netRevenue;
        cogsByDay[d] = (cogsByDay[d] ?? 0) + sign * r.cogs;
        countByDay.putIfAbsent(d, () => 0);
      }
    }

    final days = countByDay.keys.toList()..sort();
    return days
        .map((d) => DailyPoint(
              date: d,
              invoiceCount: countByDay[d]!,
              billed: netByDay[d] ?? 0.0,
              cogs: cogsByDay[d] ?? 0.0,
            ))
        .toList();
  }

  /// Adds each day's net Cash / UPI-Bank change to [rows]. Days with only
  /// ledger activity get a row with no invoices; the result stays date-sorted.
  static List<DailyPoint> mergeDailyCashUpi(
      List<DailyPoint> rows, Map<String, CashDailyNet> net) {
    final byDate = {for (final d in rows) d.date: d};
    final days = {...byDate.keys, ...net.keys}.toList()..sort();
    return days.map((day) {
      final d = byDate[day];
      final n = net[day];
      return DailyPoint(
        date: day,
        invoiceCount: d?.invoiceCount ?? 0,
        billed: d?.billed ?? 0,
        cogs: d?.cogs ?? 0,
        cash: n?.cash ?? 0,
        upiBank: n?.upiBank ?? 0,
        paidCash: n?.payCash ?? 0,
        paidUpi: n?.payUpi ?? 0,
        serviceIncome: n?.fee ?? 0,
        exchangeCount: n?.exchanges ?? 0,
      );
    }).toList();
  }

  /// Daily Report table lines: per day, an invoice line and/or a cash-exchange
  /// line, each only when the day has that activity and its type is wanted.
  static List<DailyLine> dailyLines(List<DailyPoint> rows,
          {bool invoices = true, bool exchanges = false}) =>
      [
        for (final d in rows) ...[
          if (invoices && d.hasInvoiceActivity) (d: d, exchange: false),
          if (exchanges && d.hasExchangeActivity) (d: d, exchange: true),
        ],
      ];

  /// Cells after the date for one line. With [cashUpi]: Type, Count, Sales,
  /// COGS, Profit, Margin %, Cash, UPI/Bank — an exchange line's profit is its
  /// service fee and its Cash / UPI-Bank the ledger movements; an invoice
  /// line's are the payments received. Without: Invoices .. Margin %.
  static List<String> _dailyLineCells(DailyLine l, bool cashUpi,
      String Function(double) money, String Function(double) pct) {
    final d = l.d;
    if (l.exchange) {
      return [
        'Cash exchange', '${d.exchangeCount}', '', '', money(d.serviceIncome),
        '', money(d.cash), money(d.upiBank),
      ];
    }
    return [
      if (cashUpi) 'Invoices',
      '${d.invoiceCount}', money(d.billed), money(d.cogs), money(d.profit),
      pct(d.marginPercent),
      if (cashUpi) ...[money(d.paidCash), money(d.paidUpi)],
    ];
  }

  // ── 3. Payment status breakdown ────────────────────────────────────────────

  static Future<StatusBreakdown> getPaymentStatusBreakdown(
      DateTime from, DateTime to,
      {String? currencyCode}) async {
    final rows =
        await _loadRows(from: from, to: to, currencyCode: currencyCode);
    int paid = 0, partial = 0, unpaid = 0;
    for (final r in rows) {
      switch (InvoiceCalculator.paymentStatus(
          total: r.total, paid: r.paid + r.writtenOff)) {
        case PaymentStatus.unpaid:
          unpaid++;
        case PaymentStatus.paid:
          paid++;
        case PaymentStatus.partial:
          partial++;
      }
    }
    return StatusBreakdown(paid: paid, partial: partial, unpaid: unpaid);
  }

  // ── 4. Aged receivables (all time, all overdue) ────────────────────────────

  static Future<List<AgedReceivable>> getAgedReceivables(
      {String? currencyCode}) async {
    final rows = await _loadRows(currencyCode: currencyCode);
    final now = DateTime.now();
    final result = <AgedReceivable>[];

    for (final r in rows) {
      if (r.outstanding <= InvoiceCalculator.moneyEpsilon) continue;
      final dueDate = r.dueDate != null ? DateTime.tryParse(r.dueDate!) : null;
      final bool noDueDate = dueDate == null;
      final daysOverdue =
          InvoiceCalculator.daysOverdue(dueDate: dueDate, asOf: now);
      result.add(AgedReceivable(
        documentNumber: r.number,
        customerName: r.customerName,
        outstanding: r.outstanding,
        daysOverdue: daysOverdue,
        hasNoDueDate: noDueDate,
      ));
    }
    // Sort: no-due-date last, then by days overdue descending
    result.sort((a, b) {
      if (a.hasNoDueDate != b.hasNoDueDate) return a.hasNoDueDate ? 1 : -1;
      return b.daysOverdue.compareTo(a.daysOverdue);
    });
    return result;
  }

  /// A/R Aging Summary: outstanding balance per customer split into aging
  /// buckets (all-time, as of today). Bucket boundaries match
  /// [getAgedReceivables]. Sorted by total outstanding descending.
  static Future<List<AgedReceivableSummaryRow>> getAgedReceivableSummary(
      {String? currencyCode}) async {
    final rows = await _loadRows(currencyCode: currencyCode);
    final now = DateTime.now();
    // Per customer: [current, 0-30, 31-60, 61-90, 90+, noDueDate]
    final buckets = <String, List<double>>{};
    final names = <String, String>{};

    for (final r in rows) {
      if (r.outstanding <= InvoiceCalculator.moneyEpsilon) continue;
      final dueDate = r.dueDate != null ? DateTime.tryParse(r.dueDate!) : null;
      final b = buckets.putIfAbsent(
          r.customerKey, () => <double>[0, 0, 0, 0, 0, 0]);
      names[r.customerKey] = r.customerName;
      if (dueDate == null) {
        b[5] += r.outstanding;
        continue;
      }
      final d = InvoiceCalculator.daysOverdue(dueDate: dueDate, asOf: now);
      final idx = d == 0
          ? 0
          : d <= 30
              ? 1
              : d <= 60
                  ? 2
                  : d <= 90
                      ? 3
                      : 4;
      b[idx] += r.outstanding;
    }

    final result = buckets.entries
        .map((e) => AgedReceivableSummaryRow(
              customerName: names[e.key] ?? e.key,
              current: e.value[0],
              d0to30: e.value[1],
              d31to60: e.value[2],
              d61to90: e.value[3],
              d90plus: e.value[4],
              noDueDate: e.value[5],
            ))
        .toList()
      ..sort((a, b) => b.total.compareTo(a.total));
    return result;
  }

  /// Total outstanding (all-time, not date-bound) per customer, keyed by
  /// customer_id — for a customer-list "Outstanding" column/filter/sort.
  static Future<Map<String, double>> getOutstandingByCustomer(
      {String? currencyCode}) async {
    final rows = await _loadRows(currencyCode: currencyCode);
    final result = <String, double>{};
    for (final r in rows) {
      if (r.outstanding <= InvoiceCalculator.moneyEpsilon) continue;
      result[r.customerKey] = (result[r.customerKey] ?? 0) + r.outstanding;
    }
    return result;
  }

  /// Distinct currency codes actually used across (non-deleted) invoices —
  /// for a currency picker, e.g. next to the Outstanding column.
  static Future<List<String>> getInvoiceCurrencies() async {
    final db = await _db.database;
    final rows = await db.rawQuery(
      "SELECT DISTINCT currency_code FROM invoices "
      "WHERE deleted_at IS NULL AND type = 'Invoice' AND is_draft = 0 AND currency_code IS NOT NULL",
    );
    final codes = rows.map((r) => r['currency_code'] as String).toList();
    codes.sort();
    return codes;
  }

  // ── 5. Tax collected by rate ───────────────────────────────────────────────

  /// Invoices that may carry a taxable additional charge (JSON written by
  /// [AdditionalCost.toJson]); [taxedCharges] does the exact check.
  static const _taxableChargeSql =
      "i.additional_costs LIKE '%\"taxable\":true%'";

  /// Taxed additional charges of one sales document row (columns tax_mode,
  /// tax_rate, additional_costs) — same rule as the invoice totals.
  /// Shared with the cloud edition.
  static List<({double rate, double taxable, double tax, String hsn})>
      taxedCharges(Map<String, Object?> inv) =>
          InvoiceTotalsCalculator.taxedCharges(
              AdditionalCost.listFromJson(inv['additional_costs'] as String?),
              TaxModeExtension.fromKey(inv['tax_mode'] as String?),
              (inv['tax_rate'] as num?)?.toDouble() ?? 0.0);

  static Future<List<TaxBucket>> getTaxByRate(DateTime from, DateTime to,
      {String? currencyCode}) async {
    final db = await _db.database;
    final f = AppDate.dateKeyStart(from);
    final t = AppDate.dateKeyEnd(to);
    final ccFilter = currencyCode != null
        ? 'AND (i.currency_code = ? OR i.currency_code IS NULL) '
        : '';
    final dateArgs = <Object?>[
      if (currencyCode != null) currencyCode,
      f,
      t,
    ];

    final taxByRate = <double, double>{};
    final taxableByRate = <double, double>{};
    final igstByRate = <double, double>{};

    // Returns net off tax: a credit note subtracts, a debit note adds.
    const typeSign = "(CASE WHEN i.type = 'Credit Note' THEN -1 ELSE 1 END)";
    const salesDocTypes = "i.type IN ('Invoice', 'Credit Note', 'Debit Note')";

    // Per-item mode: tax computed per line item's product_tax_rate
    final perItemRows = await db.rawQuery(
      "SELECT ii.product_tax_rate AS rate, COALESCE(i.is_interstate, 0) AS inter, "
      "SUM($typeSign * CASE WHEN ii.product_price_includes_tax = 1 "
      "THEN $_invoiceItemNetSql * ii.product_tax_rate / (100 + ii.product_tax_rate) "
      "ELSE $_invoiceItemNetSql * ii.product_tax_rate / 100 "
      "END) AS tax_amount, "
      "SUM($typeSign * CASE WHEN ii.product_price_includes_tax = 1 "
      "THEN $_invoiceItemNetSql * 100.0 / (100 + ii.product_tax_rate) "
      "ELSE $_invoiceItemNetSql END) AS taxable_amount "
      "FROM invoice_items ii "
      "JOIN invoices i ON i.id = ii.invoice_id "
      "WHERE i.deleted_at IS NULL AND $salesDocTypes "
      "AND i.is_draft = 0 "
      "AND (i.status IS NULL OR i.status != 'declined') "
      "AND i.tax_mode = 'per_item' "
      "$ccFilter"
      "AND i.date >= ? AND i.date <= ? "
      "AND ii.product_tax_rate > 0 "
      "GROUP BY ii.product_tax_rate, inter",
      dateArgs,
    );
    for (final r in perItemRows) {
      final rate = (r['rate'] as num).toDouble();
      final tax = (r['tax_amount'] as num?)?.toDouble() ?? 0;
      taxByRate[rate] = (taxByRate[rate] ?? 0) + tax;
      if ((r['inter'] as num?) == 1) {
        igstByRate[rate] = (igstByRate[rate] ?? 0) + tax;
      }
      taxableByRate[rate] = (taxableByRate[rate] ?? 0) +
          ((r['taxable_amount'] as num?)?.toDouble() ?? 0);
    }

    // Per-item mode taxable charges (global mode gets them via totals()).
    final chargeInvRows = await db.rawQuery(
      "SELECT i.type, i.tax_mode, i.tax_rate, i.additional_costs, i.is_interstate "
      "FROM invoices i "
      "WHERE i.deleted_at IS NULL AND $salesDocTypes "
      "AND i.is_draft = 0 "
      "AND (i.status IS NULL OR i.status != 'declined') "
      "AND i.tax_mode = 'per_item' AND $_taxableChargeSql "
      "$ccFilter"
      "AND i.date >= ? AND i.date <= ?",
      dateArgs,
    );
    for (final inv in chargeInvRows) {
      final sign = (inv['type'] as String?) == 'Credit Note' ? -1.0 : 1.0;
      for (final c in taxedCharges(inv)) {
        if (c.rate <= 0) continue; // like the item query above
        taxByRate[c.rate] = (taxByRate[c.rate] ?? 0) + sign * c.tax;
        taxableByRate[c.rate] = (taxableByRate[c.rate] ?? 0) + sign * c.taxable;
        if ((inv['is_interstate'] as num?) == 1) {
          igstByRate[c.rate] = (igstByRate[c.rate] ?? 0) + sign * c.tax;
        }
      }
    }

    // Global mode: single tax rate applied to the invoice subtotal
    final globalInvRows = await db.rawQuery(
      "SELECT i.id, i.type, i.tax_rate, i.additional_costs, i.is_interstate "
      "FROM invoices i "
      "WHERE i.deleted_at IS NULL AND $salesDocTypes "
      "AND i.is_draft = 0 "
      "AND (i.status IS NULL OR i.status != 'declined') "
      "AND i.tax_mode = 'global' AND i.tax_rate > 0 "
      "$ccFilter"
      "AND i.date >= ? AND i.date <= ?",
      dateArgs,
    );

    if (globalInvRows.isNotEmpty) {
      // Subquery instead of one `?` per id — see Issues.md #36.
      final itemRows = await db.rawQuery(
        "SELECT invoice_id, quantity, unit_price, product_price, discount, "
        "discount_per_unit, discount_is_percent, extra_cost, product_tax_rate, product_price_includes_tax "
        "FROM invoice_items WHERE invoice_id IN ("
        "SELECT i.id FROM invoices i "
        "WHERE i.deleted_at IS NULL AND $salesDocTypes "
        "AND i.is_draft = 0 "
        "AND (i.status IS NULL OR i.status != 'declined') "
        "AND i.tax_mode = 'global' AND i.tax_rate > 0 "
        "$ccFilter"
        "AND i.date >= ? AND i.date <= ?)",
        dateArgs,
      );
      final itemsByInv = <String, List<Map<String, dynamic>>>{};
      for (final r in itemRows) {
        (itemsByInv[r['invoice_id'] as String] ??= [])
            .add(r as Map<String, dynamic>);
      }
      for (final inv in globalInvRows) {
        final id = inv['id'] as String;
        final sign = (inv['type'] as String?) == 'Credit Note' ? -1.0 : 1.0;
        final taxRate = (inv['tax_rate'] as num?)?.toDouble() ?? 0.0;
        final totals = InvoiceTotalsCalculator.totals(
          lines: (itemsByInv[id] ?? []).map((r) =>
              InvoiceTotalsCalculator.lineFromDbRow(r,
                  taxMode: TaxMode.global,
                  globalTaxRatePercent: taxRate * 100)),
          taxMode: TaxMode.global,
          globalTaxRate: taxRate,
          globalTaxRateFormat: TaxRateFormat.fraction,
          additionalCosts:
              AdditionalCost.listFromJson(inv['additional_costs'] as String?),
        );
        final tax = totals.tax;
        final ratePercent = taxRate * 100;
        if (tax > 0) {
          taxByRate[ratePercent] = (taxByRate[ratePercent] ?? 0) + sign * tax;
          taxableByRate[ratePercent] = (taxableByRate[ratePercent] ?? 0) +
              sign * (totals.subtotal + totals.taxableChargesTotal);
          if ((inv['is_interstate'] as num?) == 1) {
            igstByRate[ratePercent] = (igstByRate[ratePercent] ?? 0) + sign * tax;
          }
        }
      }
    }

    return (taxByRate.entries
        .map((e) => TaxBucket(
              rate: e.key,
              taxCollected: e.value,
              taxableAmount: taxableByRate[e.key] ?? 0,
              igst: igstByRate[e.key] ?? 0,
            ))
        .toList()
      ..sort((a, b) => a.rate.compareTo(b.rate)));
  }

  // ── GST: HSN summary (GSTR-1 Table 12) ────────────────────────────────────

  /// Every sales line (0% included) grouped by B2B/B2C × HSN × unit × rate.
  /// Credit notes subtract, debit notes add — same scope as [getTaxByRate].
  static Future<List<HsnSummaryRow>> getHsnSummary(DateTime from, DateTime to,
      {String? currencyCode}) async {
    final db = await _db.database;
    final rows = await db.rawQuery(
      "SELECT ii.product_hsn_code, ii.unit AS line_unit, ii.product_unit, "
      "ii.quantity, ii.unit_price, ii.product_price, ii.discount, "
      "ii.discount_per_unit, ii.discount_is_percent, ii.extra_cost, "
      "ii.product_tax_rate, ii.product_price_includes_tax, "
      "i.type, i.tax_mode, i.tax_rate, i.is_interstate, i.customer_gstin, "
      "i.customer_name "
      "FROM invoice_items ii "
      "JOIN invoices i ON i.id = ii.invoice_id "
      "WHERE i.deleted_at IS NULL "
      "AND i.type IN ('Invoice', 'Credit Note', 'Debit Note') "
      "AND i.is_draft = 0 "
      "AND (i.status IS NULL OR i.status != 'declined') "
      "${currencyCode != null ? 'AND (i.currency_code = ? OR i.currency_code IS NULL) ' : ''}"
      "AND i.date >= ? AND i.date <= ?",
      [
        if (currencyCode != null) currencyCode,
        AppDate.dateKeyStart(from),
        AppDate.dateKeyEnd(to),
      ],
    );
    final chargeInvoices = await db.rawQuery(
      "SELECT i.type, i.tax_mode, i.tax_rate, i.additional_costs, "
      "i.is_interstate, i.customer_gstin, i.customer_name "
      "FROM invoices i "
      "WHERE i.deleted_at IS NULL "
      "AND i.type IN ('Invoice', 'Credit Note', 'Debit Note') "
      "AND i.is_draft = 0 "
      "AND (i.status IS NULL OR i.status != 'declined') "
      "AND $_taxableChargeSql "
      "${currencyCode != null ? 'AND (i.currency_code = ? OR i.currency_code IS NULL) ' : ''}"
      "AND i.date >= ? AND i.date <= ?",
      [
        if (currencyCode != null) currencyCode,
        AppDate.dateKeyStart(from),
        AppDate.dateKeyEnd(to),
      ],
    );
    return hsnSummaryFromLines(rows, chargeInvoices: chargeInvoices);
  }

  /// Groups raw sales lines (columns of the [getHsnSummary] query) into
  /// HSN rows; [chargeInvoices] (document rows with additional_costs) add
  /// one quantity-less line per taxed charge. Shared with the cloud
  /// edition, whose RPCs return the same columns.
  static List<HsnSummaryRow> hsnSummaryFromLines(
      List<Map<String, Object?>> rows,
      {List<Map<String, Object?>> chargeInvoices = const []}) {
    // key → [qty, taxable, igst, cgst+sgst]
    final sums = <String, List<double>>{};
    final heads = <String, (bool, String, String, double)>{};
    final badGstin = <String, Set<String>>{};
    void add(Map<String, Object?> doc, String hsn, String unit, double rate,
        double qty, double taxable, double tax) {
      final sign = doc['type'] == 'Credit Note' ? -1.0 : 1.0;
      final b2b = ((doc['customer_gstin'] as String?) ?? '').trim().isNotEmpty;
      final key = '$b2b|$hsn|$unit|$rate';
      heads[key] = (b2b, hsn, unit, rate);
      if (b2b && GstUtils.stateCodeFromGstin(doc['customer_gstin'] as String) == null) {
        badGstin.putIfAbsent(key, () => {}).add((doc['customer_name'] as String?) ?? '');
      }
      final s = sums.putIfAbsent(key, () => [0, 0, 0, 0]);
      s[0] += sign * qty;
      s[1] += sign * taxable;
      s[(doc['is_interstate'] as num?) == 1 ? 2 : 3] += sign * tax;
    }

    for (final inv in chargeInvoices) {
      for (final c in taxedCharges(inv)) {
        add(inv, c.hsn, '', c.rate, 0, c.taxable, c.tax);
      }
    }
    for (final r in rows) {
      final perItem = r['tax_mode'] == 'per_item';
      final globalPct = ((r['tax_rate'] as num?)?.toDouble() ?? 0) * 100;
      final line = InvoiceTotalsCalculator.lineFromDbRow(r,
          taxMode: perItem ? TaxMode.perItem : TaxMode.global,
          globalTaxRatePercent: globalPct);
      final rate = perItem ? line.taxRatePercent : globalPct;
      final hsn = ((r['product_hsn_code'] as String?) ?? '').trim();
      final lineUnit = ((r['line_unit'] as String?) ?? '').trim();
      final unit = lineUnit.isNotEmpty
          ? lineUnit
          : ((r['product_unit'] as String?) ?? '').trim();
      add(r, hsn, unit, rate, (r['quantity'] as num?)?.toDouble() ?? 0,
          line.lineTotal, line.lineTotal * rate / 100);
    }

    return [
      for (final e in sums.entries)
        HsnSummaryRow(
          b2b: heads[e.key]!.$1,
          hsn: heads[e.key]!.$2,
          unit: heads[e.key]!.$3,
          rate: heads[e.key]!.$4,
          quantity: e.value[0],
          taxable: e.value[1],
          igst: e.value[2],
          cgst: e.value[3] / 2,
          invalidGstinCustomers: badGstin[e.key] ?? const {},
        ),
    ]..sort((a, b) => a.b2b != b.b2b
        ? (a.b2b ? -1 : 1)
        : a.hsn != b.hsn
            ? a.hsn.compareTo(b.hsn)
            : a.rate.compareTo(b.rate));
  }

  static String exportHsnSummaryCsv(List<HsnSummaryRow> list) {
    return buildQuotedCsv([
      ['Supply Type', 'HSN', 'Unit', 'Total Quantity', 'Total Value', 'Rate (%)',
        'Taxable Value', 'Integrated Tax', 'Central Tax', 'State/UT Tax'],
      for (final r in list)
        [
          r.b2b ? 'B2B' : 'B2C',
          r.hsn,
          r.unit,
          r.quantity.toStringAsFixed(2),
          r.totalValue.toStringAsFixed(2),
          r.rate.toStringAsFixed(r.rate % 1 == 0 ? 0 : 2),
          r.taxable.toStringAsFixed(2),
          r.igst.toStringAsFixed(2),
          r.cgst.toStringAsFixed(2),
          r.sgst.toStringAsFixed(2),
        ],
    ]);
  }

  // ── GST: documents issued (GSTR-1 Table 13) ───────────────────────────────

  /// First/last number, count and deleted (= cancelled) count per sales
  /// document type dated in the period. Drafts have no number and are skipped.
  static Future<List<DocumentIssuedRow>> getDocumentsIssued(
      DateTime from, DateTime to) async {
    final db = await _db.database;
    final rows = await db.rawQuery(
      "SELECT type, MIN(CAST(invoice_number AS INTEGER)) AS lo, "
      "MAX(CAST(invoice_number AS INTEGER)) AS hi, COUNT(*) AS total, "
      "SUM(CASE WHEN deleted_at IS NOT NULL THEN 1 ELSE 0 END) AS cancelled "
      "FROM invoices "
      "WHERE type IN ('Invoice', 'Credit Note', 'Debit Note') "
      "AND is_draft = 0 AND invoice_number IS NOT NULL "
      "AND date >= ? AND date <= ? "
      "GROUP BY type",
      [AppDate.dateKeyStart(from), AppDate.dateKeyEnd(to)],
    );
    return documentsIssuedFromRows(rows);
  }

  /// Formats per-type number ranges (type, lo, hi, total, cancelled) with the
  /// PDF prefix rules. Shared with the cloud edition's RPC.
  /// Printed number prefix per document type + the leading-zeros setting —
  /// same rules as the PDF (PdfService). Shared with the GSTR-1 export.
  static Future<({Map<String, String> prefixes, bool leadingZeros})>
      documentNumbering() async {
    final settings = BackendServices.settings;
    String dashed(String raw) {
      final p = raw.replaceFirst(RegExp(r'-+$'), '');
      return p.isNotEmpty ? '$p-' : '';
    }
    final invPrefix =
        (await settings.getSetting(SettingKey.invoicePrefix)) ?? 'INV';
    return (
      prefixes: {
        'Invoice': invPrefix.isNotEmpty ? '$invPrefix-' : '',
        'Credit Note': dashed(
            (await settings.getSetting(SettingKey.creditNotePrefix)) ?? 'CN'),
        'Debit Note': dashed(
            (await settings.getSetting(SettingKey.debitNotePrefix)) ?? 'DN'),
      },
      leadingZeros:
          (await settings.getSetting(SettingKey.invoiceLeadingZeros)) != 'false',
    );
  }

  static Future<List<DocumentIssuedRow>> documentsIssuedFromRows(
      List<Map<String, Object?>> rows) async {
    final (:prefixes, :leadingZeros) = await documentNumbering();
    String number(String type, Object? n) {
      final s = '${(n as num?)?.toInt() ?? 0}';
      return '${prefixes[type]}${leadingZeros ? s.padLeft(8, '0') : s}';
    }

    const order = ['Invoice', 'Debit Note', 'Credit Note'];
    return [
      for (final r in rows)
        DocumentIssuedRow(
          type: r['type'] as String,
          from: number(r['type'] as String, r['lo']),
          to: number(r['type'] as String, r['hi']),
          total: (r['total'] as num).toInt(),
          cancelled: (r['cancelled'] as num?)?.toInt() ?? 0,
        ),
    ]..sort((a, b) => order.indexOf(a.type).compareTo(order.indexOf(b.type)));
  }

  static String exportDocumentsIssuedCsv(List<DocumentIssuedRow> list) {
    const nature = {
      'Invoice': 'Invoices for outward supply',
      'Debit Note': 'Debit Note',
      'Credit Note': 'Credit Note',
    };
    return buildQuotedCsv([
      ['Nature of Document', 'Sr. No. From', 'Sr. No. To', 'Total Number',
        'Cancelled', 'Net Issued'],
      for (final r in list)
        [
          nature[r.type] ?? r.type,
          r.from,
          r.to,
          '${r.total}',
          '${r.cancelled}',
          '${r.netIssued}',
        ],
    ]);
  }

  // ── 6. Top customers ──────────────────────────────────────────────────────

  static Future<List<TopCustomer>> getTopCustomers(
    DateTime from,
    DateTime to, {
    int limit = 500,
    String? currencyCode,
  }) async {
    final rows =
        await _loadRows(from: from, to: to, currencyCode: currencyCode);

    final byCustomer = <String, List<_InvRow>>{};
    for (final r in rows) {
      (byCustomer[r.customerKey] ??= []).add(r);
    }

    // Net a customer's billed total: − credit notes, + debit notes.
    final noteAdjByCustomer = <String, double>{};
    final noteNameByCustomer = <String, String>{};
    for (final entry in {'Credit Note': -1.0, 'Debit Note': 1.0}.entries) {
      final sign = entry.value;
      final noteRows = await _loadRows(
          type: entry.key, from: from, to: to, currencyCode: currencyCode);
      for (final r in noteRows) {
        noteAdjByCustomer[r.customerKey] =
            (noteAdjByCustomer[r.customerKey] ?? 0) + sign * r.total;
        noteNameByCustomer[r.customerKey] = r.customerName;
      }
    }

    final keys = {...byCustomer.keys, ...noteAdjByCustomer.keys};
    final result = keys.map((key) {
      final invRows = byCustomer[key] ?? const <_InvRow>[];
      double billed = 0, collected = 0, outstanding = 0;
      for (final r in invRows) {
        billed += r.total;
        collected += r.paid;
        outstanding += r.outstanding;
      }
      billed += noteAdjByCustomer[key] ?? 0;
      return TopCustomer(
        name: invRows.isNotEmpty
            ? invRows.first.customerName
            : (noteNameByCustomer[key] ?? key),
        invoiceCount: invRows.length,
        billed: billed,
        collected: collected,
        outstanding: outstanding,
      );
    }).toList()
      ..sort((a, b) => b.billed.compareTo(a.billed));

    return result.take(limit).toList();
  }

  static Future<List<CustomerStatementCustomer>> getStatementCustomers({
    String? currencyCode,
  }) async {
    final db = await _db.database;
    final sb = StringBuffer(
      "type = 'Invoice' AND deleted_at IS NULL AND is_draft = 0 "
      "AND COALESCE(NULLIF(customer_id, ''), customer_name) IS NOT NULL",
    );
    final args = <Object?>[];
    if (currencyCode != null) {
      sb.write(' AND (currency_code = ? OR currency_code IS NULL)');
      args.add(currencyCode);
    }

    final rows = await db.rawQuery(
      "SELECT COALESCE(NULLIF(customer_id, ''), customer_name) AS customer_key, "
      "COALESCE(NULLIF(customer_name, ''), 'Unknown') AS customer_name, "
      'COUNT(*) AS invoice_count '
      'FROM invoices '
      'WHERE ${sb.toString()} '
      'GROUP BY customer_key '
      'ORDER BY customer_name COLLATE NOCASE',
      args,
    );

    return rows
        .map((r) => CustomerStatementCustomer(
              key: CustomerIdentity.key(
                id: r['customer_key'] as String?,
                name: r['customer_name'] as String?,
              ),
              name: CustomerIdentity.displayName(r['customer_name'] as String?),
              invoiceCount: (r['invoice_count'] as num).toInt(),
            ))
        .toList();
  }

  static Future<List<CustomerStatement>> getCustomerStatements(
    String customerKey,
    DateTime from,
    DateTime to, {
    String? currencyCode,
  }) async {
    final rows = await _loadRows(
      customerKey: customerKey,
      currencyCode: currencyCode,
    );
    if (rows.isEmpty) return [];

    final db = await _db.database;
    // Bare day key: payment / refund dates have no time, so a `T00:00` key would
    // put the first day's into the opening balance.
    final f = AppDate.dateKey(from);
    final t = AppDate.dateKeyEnd(to);
    final byCurrency = <String, List<_InvRow>>{};
    for (final row in rows) {
      (byCurrency[row.currencyCode] ??= []).add(row);
    }

    // Credit / Debit notes for this customer — same total/date shape as an
    // invoice row, so they reuse the loader. A credit note lowers the balance
    // (credit line), a debit note raises it (debit line).
    final creditNotes = await _loadRows(
        type: 'Credit Note', customerKey: customerKey, currencyCode: currencyCode);
    final debitNotes = await _loadRows(
        type: 'Debit Note', customerKey: customerKey, currencyCode: currencyCode);
    final creditNotesByCurrency = <String, List<_InvRow>>{};
    for (final r in creditNotes) {
      (creditNotesByCurrency[r.currencyCode] ??= []).add(r);
    }
    final debitNotesByCurrency = <String, List<_InvRow>>{};
    for (final r in debitNotes) {
      (debitNotesByCurrency[r.currencyCode] ??= []).add(r);
    }

    final statements = <CustomerStatement>[];
    for (final entry in byCurrency.entries) {
      final currencyRows = entry.value;
      final ids = currencyRows.map((r) => r.id).toList();
      final paymentRows = await queryInChunks(
        ids,
        (chunk, ph) => db.rawQuery(
          'SELECT invoice_id, receipt_number, amount_paid, date_paid, '
          'payment_method, notes '
          'FROM invoice_payments WHERE invoice_id IN ($ph) '
          'ORDER BY date_paid ASC, rowid ASC',
          chunk,
        ),
      );
      final invoicesById = {for (final r in currencyRows) r.id: r};
      final drafts = <_StatementLineDraft>[];
      double opening = 0;
      double invoiced = 0;
      double paid = 0;
      double overdue = 0;

      for (final invoice in currencyRows) {
        if (invoice.date.compareTo(f) < 0) {
          opening += invoice.total;
        } else if (invoice.date.compareTo(t) <= 0) {
          invoiced += invoice.total;
          drafts.add(_StatementLineDraft(
            date: invoice.date,
            order: 0,
            type: 'Invoice',
            reference: invoice.number,
            description: 'Invoice raised',
            debit: invoice.total,
            credit: 0,
          ));
        }

        final dueDate = invoice.dueDate;
        if (InvoiceCalculator.isOverdue(
          dueDate: dueDate == null ? null : DateTime.tryParse(dueDate),
          outstanding: invoice.outstanding,
        )) {
          overdue += invoice.outstanding;
        }
      }

      for (final payment in paymentRows) {
        final invoice = invoicesById[payment['invoice_id'] as String];
        if (invoice == null) continue;
        final method = payment['payment_method'] as String?;
        // The credit note's own line below already lowers the balance.
        if (method == 'Credit Note' || method == 'Customer Credit') continue;
        final date = payment['date_paid'] as String? ?? '';
        final amount = (payment['amount_paid'] as num?)?.toDouble() ?? 0;
        if (date.compareTo(f) < 0) {
          opening -= amount;
        } else if (date.compareTo(t) <= 0) {
          if (method == badDebtPaymentMethod) {
            final reason = payment['notes'] as String? ?? '';
            drafts.add(_StatementLineDraft(
              date: date,
              order: 1,
              type: 'Written off',
              reference: invoice.number,
              description: reason.isEmpty
                  ? 'Written off for ${invoice.number}'
                  : 'Written off for ${invoice.number} ($reason)',
              debit: 0,
              credit: amount,
            ));
            continue;
          }
          paid += amount;
          drafts.add(_StatementLineDraft(
            date: date,
            order: 1,
            type: 'Payment',
            reference: payment['receipt_number'] as String? ?? invoice.number,
            description: method == null || method.isEmpty
                ? 'Payment for ${invoice.number}'
                : 'Payment for ${invoice.number} ($method)',
            debit: 0,
            credit: amount,
          ));
        }
      }

      // Credit notes → credit lines (customer owes less)
      final cnRows = creditNotesByCurrency[entry.key] ?? const <_InvRow>[];
      for (final cn in cnRows) {
        if (cn.date.compareTo(f) < 0) {
          opening -= cn.total;
        } else if (cn.date.compareTo(t) <= 0) {
          drafts.add(_StatementLineDraft(
            date: cn.date,
            order: 2,
            type: 'Credit Note',
            reference: cn.number,
            description: 'Credit note',
            debit: 0,
            credit: cn.total,
          ));
        }
      }

      // Debit notes → debit lines (customer owes more)
      final dnRows = debitNotesByCurrency[entry.key] ?? const <_InvRow>[];
      for (final dn in dnRows) {
        if (dn.date.compareTo(f) < 0) {
          opening += dn.total;
        } else if (dn.date.compareTo(t) <= 0) {
          invoiced += dn.total;
          drafts.add(_StatementLineDraft(
            date: dn.date,
            order: 2,
            type: 'Debit Note',
            reference: dn.number,
            description: 'Debit note',
            debit: dn.total,
            credit: 0,
          ));
        }
      }

      // Refunds against those credit notes → debit lines (cash paid back)
      if (cnRows.isNotEmpty) {
        final cnIds = cnRows.map((r) => r.id).toList();
        final cnNumbers = {for (final r in cnRows) r.id: r.number};
        final cnPh = List.filled(cnIds.length, '?').join(',');
        final refundRows = await db.rawQuery(
          'SELECT credit_note_id, amount, date_refunded, refund_method '
          'FROM refunds WHERE credit_note_id IN ($cnPh) '
          'ORDER BY date_refunded ASC, rowid ASC',
          cnIds,
        );
        for (final r in refundRows) {
          final date = r['date_refunded'] as String? ?? '';
          final amount = (r['amount'] as num?)?.toDouble() ?? 0;
          if (date.compareTo(f) < 0) {
            opening += amount;
          } else if (date.compareTo(t) <= 0) {
            final method = r['refund_method'] as String?;
            drafts.add(_StatementLineDraft(
              date: date,
              order: 3,
              type: 'Refund',
              reference: cnNumbers[r['credit_note_id']] ?? '',
              description: method == null || method.isEmpty
                  ? 'Refund'
                  : 'Refund ($method)',
              debit: amount,
              credit: 0,
            ));
          }
        }
      }

      drafts.sort((a, b) {
        // By day: payments have no time, so they sorted above their invoice.
        final byDay = a.date.split('T').first.compareTo(b.date.split('T').first);
        if (byDay != 0) return byDay;
        final byOrder = a.order.compareTo(b.order);
        return byOrder != 0 ? byOrder : a.date.compareTo(b.date);
      });

      var running = opening;
      final lines = drafts.map((draft) {
        running += draft.debit - draft.credit;
        return CustomerStatementLine(
          date: draft.date,
          type: draft.type,
          reference: draft.reference,
          description: draft.description,
          debit: draft.debit,
          credit: draft.credit,
          balance: running,
        );
      }).toList();

      statements.add(CustomerStatement(
        customerKey: customerKey,
        customerName: currencyRows.first.customerName,
        currencyCode: entry.key,
        currencySymbol: currencyRows.first.currencySymbol,
        openingBalance: opening,
        invoiced: invoiced,
        paid: paid,
        closingBalance: running,
        overdueBalance: overdue,
        lines: lines,
      ));
    }

    statements.sort((a, b) => a.currencyCode.compareTo(b.currencyCode));
    return statements;
  }

  // ── 7. Top products ───────────────────────────────────────────────────────

  static Future<List<TopProduct>> getTopProducts(
    DateTime from,
    DateTime to, {
    int limit = 500,
    String? currencyCode,
    bool rankByProfit = false,
  }) async {
    final db = await _db.database;
    final f = AppDate.dateKeyStart(from);
    final t = AppDate.dateKeyEnd(to);
    final ccFilter = currencyCode != null
        ? 'AND (i.currency_code = ? OR i.currency_code IS NULL) '
        : '';
    final args = <Object?>[
      if (currencyCode != null) currencyCode,
      f,
      t,
      limit,
    ];
    // A credit note's lines subtract from a product's totals; a debit note's add.
    const s = "(CASE WHEN i.type = 'Credit Note' THEN -1 ELSE 1 END)";
    final orderBy = rankByProfit
        ? '(SUM($s * ($_invoiceItemTaxableNetSql)) - SUM($s * ii.quantity * ii.product_purchase_price))'
        : 'revenue';
    final rows = await db.rawQuery(
      "SELECT ii.product_name, "
      "SUM($s * ii.quantity) AS units_sold, "
      "SUM($s * ($_invoiceItemTaxableNetSql)) AS revenue, "
      "SUM($s * ($_invoiceItemDiscountSql)) AS discount_given, "
      "SUM($s * ii.quantity * ii.product_purchase_price) AS cogs "
      "FROM invoice_items ii "
      "JOIN invoices i ON i.id = ii.invoice_id "
      "WHERE i.deleted_at IS NULL "
      "AND i.is_draft = 0 "
      "AND i.type IN ('Invoice', 'Credit Note', 'Debit Note') "
      "AND (i.status IS NULL OR i.status != 'declined') "
      "$ccFilter"
      "AND i.date >= ? AND i.date <= ? "
      "GROUP BY ii.product_name ORDER BY $orderBy DESC LIMIT ?",
      args,
    );
    return rows
        .map((r) => TopProduct(
              name: r['product_name'] as String? ?? 'Unknown',
              unitsSold: (r['units_sold'] as num).toDouble(),
              revenue: (r['revenue'] as num).toDouble(),
              discountGiven: (r['discount_given'] as num).toDouble(),
              cogs: (r['cogs'] as num?)?.toDouble() ?? 0.0,
            ))
        .toList();
  }

  // ── 7b. Inventory valuation ───────────────────────────────────────────────
  // "Tracked" products = type='product' AND unlimited_stock=0 — the only rows
  // with a meaningful "capital blocked in stock" figure. Services and
  // unlimited-stock items are excluded from the totals (counted separately).

  static const _trackedProductWhere =
      "type = 'product' AND unlimited_stock = 0";

  static Future<InventoryValuationSummary> getInventoryValuationSummary() async {
    final db = await _db.database;
    final rows = await db.rawQuery(
      'SELECT COALESCE(SUM(stock * purchase_price), 0) AS stock_value, '
      'COALESCE(SUM(stock * price), 0) AS retail_value, '
      'COALESCE(SUM(stock), 0) AS total_units, '
      'COUNT(*) AS product_count '
      'FROM products WHERE $_trackedProductWhere',
    );
    final excludedRows = await db.rawQuery(
      "SELECT COUNT(*) AS excluded_count FROM products "
      "WHERE NOT ($_trackedProductWhere)",
    );
    final r = rows.first;
    return InventoryValuationSummary(
      stockValue: (r['stock_value'] as num).toDouble(),
      retailValue: (r['retail_value'] as num).toDouble(),
      totalUnits: stockQty(r['total_units'] as num),
      productCount: (r['product_count'] as num).toInt(),
      excludedCount: (excludedRows.first['excluded_count'] as num).toInt(),
    );
  }

  /// [limit] caps the row list for on-screen display; pass null for exports
  /// so the file always contains every tracked product, never a partial set.
  static Future<List<InventoryValuationRow>> getInventoryValuationRows({
    int? limit = 500,
  }) async {
    final db = await _db.database;
    final rows = await db.rawQuery(
      'SELECT id, name, stock, purchase_price, price, unit FROM products '
      'WHERE $_trackedProductWhere '
      'ORDER BY (stock * purchase_price) DESC'
      '${limit != null ? ' LIMIT $limit' : ''}',
    );
    return rows
        .map((r) => InventoryValuationRow(
              productId: r['id'] as String? ?? '',
              name: r['name'] as String? ?? '',
              stock: r['stock'] as num? ?? 0,
              purchasePrice: (r['purchase_price'] as num?)?.toDouble() ?? 0.0,
              price: (r['price'] as num?)?.toDouble() ?? 0.0,
              unit: r['unit'] as String? ?? '',
            ))
        .toList();
  }

  static String exportInventoryValuationCsv(
    List<InventoryValuationRow> rows,
    InventoryValuationSummary summary,
  ) {
    return buildQuotedCsv([
      ['SL', 'Product', 'Stock', 'Purchase Price', 'Stock Value', 'Sale Value'],
      for (var i = 0; i < rows.length; i++)
        [
          i + 1,
          rows[i].name,
          rows[i].stock,
          rows[i].purchasePrice.toStringAsFixed(2),
          rows[i].stockValue.toStringAsFixed(2),
          rows[i].retailValue.toStringAsFixed(2),
        ],
      [
        '',
        'Total',
        summary.totalUnits,
        '',
        summary.stockValue.toStringAsFixed(2),
        summary.retailValue.toStringAsFixed(2),
      ],
    ]);
  }

  static Future<Uint8List> exportInventoryValuationPdf(
    List<InventoryValuationRow> rows,
    InventoryValuationSummary summary, {
    required String currencySymbol,
    bool showFooterBranding = true,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company,
                title: 'INVENTORY VALUATION',
                generatedOn: generatedOn),
            pw.Text(
                'Blocked value: ${money(summary.stockValue)}   •   '
                '${summary.productCount} product(s)',
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize,
                color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            defaultColumnWidth: MeasuredOnceColumnWidth(),
            headers: [
              'SL',
              'Product',
              'Stock',
              'Purchase Price',
              'Stock Value',
              'Sale Value',
            ],
            data: [
              for (var i = 0; i < rows.length; i++)
                [
                  '${i + 1}',
                  rows[i].name,
                  '${rows[i].stock}',
                  money(rows[i].purchasePrice),
                  money(rows[i].stockValue),
                  money(rows[i].retailValue),
                ],
              [
                '',
                'Total',
                '${summary.totalUnits}',
                '',
                money(summary.stockValue),
                money(summary.retailValue),
              ],
            ],
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
                color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration:
                const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              0: pw.Alignment.centerRight,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerRight,
              3: pw.Alignment.centerRight,
              4: pw.Alignment.centerRight,
              5: pw.Alignment.centerRight,
            },
            cellHeight: 22,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
        ],
      ),
    );
    return doc.save();
  }

  // ── 7b. Batch reports (BatchStockPlan.md P7) ──────────────────────────────
  // Rows from BatchService.batchStockRows; month-end expiry printed MMM/YYYY (D16), exact dates in full.

  /// Month-end (month + year entry) → MMM/YYYY like the invoice PDF; an
  /// exact date (e.g. seeded from product details) keeps its day.
  static String batchExpiryLabel(String? iso) {
    final d = DateTime.tryParse(iso ?? '');
    if (d == null) return '';
    final monthEnd = d.add(const Duration(days: 1)).day == 1;
    return DateFormat(monthEnd ? 'MMM/yyyy' : 'dd/MMM/yyyy').format(d).toUpperCase();
  }

  static String exportNearExpiryCsv(List<BatchStockRow> rows, DateTime today) =>
      buildQuotedCsv([
        ['SL', 'Product', 'Batch', 'Expiry', 'Status', 'Stock', 'Unit Cost', 'Stock Value'],
        for (var i = 0; i < rows.length; i++)
          [
            i + 1,
            rows[i].productName,
            rows[i].batch.batchNumber,
            batchExpiryLabel(rows[i].batch.expiryDate),
            rows[i].batch.isExpired(today) ? 'Expired' : '',
            rows[i].batch.stock,
            rows[i].unitCost.toStringAsFixed(2),
            rows[i].value.toStringAsFixed(2),
          ],
        ['', 'Total', '', '', '', stockQty(rows.fold<num>(0, (s, r) => s + r.batch.stock)), '',
          rows.fold<double>(0, (s, r) => s + r.value).toStringAsFixed(2)],
      ]);

  static String exportBatchStockCsv(List<BatchStockRow> rows) => buildQuotedCsv([
        ['SL', 'Product', 'Batch', 'Expiry', 'MRP', 'Stock', 'Unit Cost', 'Stock Value'],
        for (var i = 0; i < rows.length; i++)
          [
            i + 1,
            rows[i].productName,
            rows[i].batch.batchNumber,
            batchExpiryLabel(rows[i].batch.expiryDate),
            rows[i].batch.mrp?.toStringAsFixed(2) ?? '',
            rows[i].batch.stock,
            rows[i].unitCost.toStringAsFixed(2),
            rows[i].value.toStringAsFixed(2),
          ],
        ['', 'Total', '', '', '', stockQty(rows.fold<num>(0, (s, r) => s + r.batch.stock)), '',
          rows.fold<double>(0, (s, r) => s + r.value).toStringAsFixed(2)],
      ]);

  static Future<Uint8List> exportNearExpiryPdf(
    List<BatchStockRow> rows, {
    required DateTime today,
    required int days,
    required String currencySymbol,
    bool showFooterBranding = true,
  }) {
    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    final expired = rows.where((r) => r.batch.isExpired(today)).length;
    return _batchTablePdf(
      title: 'NEAR EXPIRY STOCK',
      subtitle: 'Expired or expiring within $days days   •   '
          '${rows.length} batch(es), $expired expired   •   '
          'Value: ${money(rows.fold<double>(0, (s, r) => s + r.value))}',
      headers: ['SL', 'Product', 'Batch', 'Expiry', 'Status', 'Stock', 'Unit Cost', 'Stock Value'],
      data: [
        for (var i = 0; i < rows.length; i++)
          [
            '${i + 1}',
            rows[i].productName,
            rows[i].batch.batchNumber,
            batchExpiryLabel(rows[i].batch.expiryDate),
            rows[i].batch.isExpired(today) ? 'EXPIRED' : '',
            '${rows[i].batch.stock}',
            money(rows[i].unitCost),
            money(rows[i].value),
          ],
      ],
      showFooterBranding: showFooterBranding,
    );
  }

  static Future<Uint8List> exportBatchStockPdf(
    List<BatchStockRow> rows, {
    required String currencySymbol,
    bool showFooterBranding = true,
  }) {
    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    return _batchTablePdf(
      title: 'BATCH-WISE STOCK',
      subtitle: '${rows.length} batch(es)   •   '
          'Value: ${money(rows.fold<double>(0, (s, r) => s + r.value))}',
      headers: ['SL', 'Product', 'Batch', 'Expiry', 'MRP', 'Stock', 'Unit Cost', 'Stock Value'],
      data: [
        for (var i = 0; i < rows.length; i++)
          [
            '${i + 1}',
            rows[i].productName,
            rows[i].batch.batchNumber,
            batchExpiryLabel(rows[i].batch.expiryDate),
            rows[i].batch.mrp == null ? '' : money(rows[i].batch.mrp!),
            '${rows[i].batch.stock}',
            money(rows[i].unitCost),
            money(rows[i].value),
          ],
        ['', 'Total', '', '', '', '${stockQty(rows.fold<num>(0, (s, r) => s + r.batch.stock))}', '',
          money(rows.fold<double>(0, (s, r) => s + r.value))],
      ],
      showFooterBranding: showFooterBranding,
    );
  }

  // Both batch reports: SL, Product, Batch, Expiry, text, then 3 numbers.
  static Future<Uint8List> _batchTablePdf({
    required String title,
    required String subtitle,
    required List<String> headers,
    required List<List<String>> data,
    required bool showFooterBranding,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(company: company, title: title, generatedOn: generatedOn),
            pw.Text(subtitle,
                style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize, color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            headers: headers,
            data: data,
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold, fontSize: 9, color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            columnWidths: {
              0: const pw.FixedColumnWidth(24),
              1: const pw.FlexColumnWidth(3),
              2: const pw.FlexColumnWidth(1.4),
              3: const pw.FlexColumnWidth(1.2),
              4: const pw.FlexColumnWidth(1.2),
              5: const pw.FlexColumnWidth(0.9),
              6: const pw.FlexColumnWidth(1.4),
              7: const pw.FlexColumnWidth(1.6),
            },
            cellAlignments: {
              0: pw.Alignment.centerRight,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerLeft,
              3: pw.Alignment.centerLeft,
              4: pw.Alignment.center,
              5: pw.Alignment.centerRight,
              6: pw.Alignment.centerRight,
              7: pw.Alignment.centerRight,
            },
            cellHeight: 22,
            oddRowDecoration: const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
        ],
      ),
    );
    return doc.save();
  }

  // ── 8. Quotation conversion ───────────────────────────────────────────────

  static Future<QuotationStats> getQuotationStats(
    DateTime from,
    DateTime to, {
    String? currencyCode,
  }) async {
    final db = await _db.database;
    final f = AppDate.dateKeyStart(from);
    final t = AppDate.dateKeyEnd(to);
    final currencyFilter = currencyCode != null
        ? 'AND (currency_code = ? OR currency_code IS NULL) '
        : '';
    final args = <Object?>[
      if (currencyCode != null) currencyCode,
      f,
      t,
    ];

    final qr = await db.rawQuery(
      "SELECT COUNT(*) AS cnt FROM invoices "
      "WHERE type = 'Quotation' AND deleted_at IS NULL AND is_draft = 0 "
      "$currencyFilter"
      "AND date >= ? AND date <= ?",
      args,
    );
    final quotationsIssued = (qr.first['cnt'] as int?) ?? 0;

    final ir = await db.rawQuery(
      "SELECT COUNT(*) AS cnt FROM invoices "
      "WHERE type = 'Invoice' AND deleted_at IS NULL AND is_draft = 0 "
      "$currencyFilter"
      "AND date >= ? AND date <= ?",
      args,
    );
    final invoicesInPeriod = (ir.first['cnt'] as int?) ?? 0;

    final rate = quotationsIssued == 0
        ? 0.0
        : (invoicesInPeriod / quotationsIssued * 100).clamp(0.0, 100.0);

    return QuotationStats(
      quotationsIssued: quotationsIssued,
      invoicesInPeriod: invoicesInPeriod,
      conversionRate: rate,
    );
  }

  // ── CSV export helpers ─────────────────────────────────────────────────────

  /// [cashUpi] adds the Type column and Cash / UPI-Bank columns, see
  /// [_dailyLineCells].
  static String exportDailyReportCsv(List<DailyLine> lines,
      {bool cashUpi = false}) {
    return buildQuotedCsv([
      cashUpi
          ? ['Date', 'Type', 'Count', 'Sales', 'COGS', 'Profit', 'Margin %',
              'Cash', 'UPI/Bank']
          : ['Date', 'Invoices', 'Sales', 'COGS', 'Profit', 'Margin %'],
      for (final l in lines)
        [
          l.d.date,
          ..._dailyLineCells(l, cashUpi, (v) => v.toStringAsFixed(2),
              (v) => v.toStringAsFixed(1)),
        ],
    ]);
  }

  static String exportTrendCsv(List<MonthlyPoint> trend) {
    final tInvoices = trend.fold<int>(0, (a, p) => a + p.invoiceCount);
    final tBilled = trend.fold<double>(0, (a, p) => a + p.billed);
    final tCollected = trend.fold<double>(0, (a, p) => a + p.collected);
    final tOutstanding = trend.fold<double>(0, (a, p) => a + p.outstanding);
    final tCogs = trend.fold<double>(0, (a, p) => a + p.cogs);
    final tNet = trend.fold<double>(0, (a, p) => a + p.netSales);
    final tProfit = trend.fold<double>(0, (a, p) => a + p.profit);
    final tMargin = tNet == 0 ? 0.0 : (tProfit / tNet) * 100;
    return buildQuotedCsv([
      [
        'Month',
        'Invoices',
        'Billed',
        'Collected',
        'Outstanding',
        'COGS',
        'Gross Profit',
        'Margin %'
      ],
      for (final p in trend)
        [
          p.month,
          p.invoiceCount,
          p.billed.toStringAsFixed(2),
          p.collected.toStringAsFixed(2),
          p.outstanding.toStringAsFixed(2),
          p.cogs.toStringAsFixed(2),
          p.profit.toStringAsFixed(2),
          p.marginPercent.toStringAsFixed(1),
        ],
      [
        'Total',
        tInvoices,
        tBilled.toStringAsFixed(2),
        tCollected.toStringAsFixed(2),
        tOutstanding.toStringAsFixed(2),
        tCogs.toStringAsFixed(2),
        tProfit.toStringAsFixed(2),
        tMargin.toStringAsFixed(1),
      ],
    ]);
  }

  static String exportTopCustomersCsv(List<TopCustomer> list) {
    final tInvoices = list.fold<int>(0, (a, c) => a + c.invoiceCount);
    final tBilled = list.fold<double>(0, (a, c) => a + c.billed);
    final tCollected = list.fold<double>(0, (a, c) => a + c.collected);
    final tOutstanding = list.fold<double>(0, (a, c) => a + c.outstanding);
    return buildQuotedCsv([
      ['Customer', 'Invoices', 'Billed', 'Collected', 'Outstanding'],
      for (final c in list)
        [
          c.name,
          c.invoiceCount,
          c.billed.toStringAsFixed(2),
          c.collected.toStringAsFixed(2),
          c.outstanding.toStringAsFixed(2),
        ],
      [
        'Total',
        tInvoices,
        tBilled.toStringAsFixed(2),
        tCollected.toStringAsFixed(2),
        tOutstanding.toStringAsFixed(2),
      ],
    ]);
  }

  /// [supplier]: supplier statement (P4) — same layout, billed for invoiced.
  static String exportCustomerStatementsCsv(
      List<CustomerStatement> statements,
      {bool supplier = false}) {
    final blocks = <String>[];
    for (final statement in statements) {
      blocks.add(buildQuotedCsv([
        [
          supplier ? 'Supplier' : 'Customer',
          statement.customerName,
          'Currency',
          statement.currencyCode
        ],
        ['Opening Balance', statement.openingBalance.toStringAsFixed(2)],
        [supplier ? 'Billed' : 'Invoiced', statement.invoiced.toStringAsFixed(2)],
        ['Paid', statement.paid.toStringAsFixed(2)],
        ['Closing Balance', statement.closingBalance.toStringAsFixed(2)],
        ['Overdue Balance', statement.overdueBalance.toStringAsFixed(2)],
        [
          'Date',
          'Type',
          'Document Number',
          'Description',
          'Debit',
          'Credit',
          'Balance'
        ],
        for (final line in statement.lines)
          [
            line.date,
            line.type,
            line.reference,
            line.description,
            line.debit.toStringAsFixed(2),
            line.credit.toStringAsFixed(2),
            line.balance.toStringAsFixed(2),
          ],
      ]));
    }
    return blocks.join('\n\n');
  }

  static String exportTopProductsCsv(List<TopProduct> list) {
    final tUnits = list.fold<double>(0, (a, p) => a + p.unitsSold);
    final tRevenue = list.fold<double>(0, (a, p) => a + p.revenue);
    final tDiscount = list.fold<double>(0, (a, p) => a + p.discountGiven);
    final tProfit = list.fold<double>(0, (a, p) => a + p.profit);
    final tMargin = tRevenue == 0 ? 0.0 : (tProfit / tRevenue) * 100;
    return buildQuotedCsv([
      ['SL', 'Product', 'Units Sold', 'Revenue', 'Discount Given', 'Profit', 'Margin %'],
      for (var i = 0; i < list.length; i++)
        [
          i + 1,
          list[i].name,
          list[i].unitsSold.toStringAsFixed(2),
          list[i].revenue.toStringAsFixed(2),
          list[i].discountGiven.toStringAsFixed(2),
          list[i].profit.toStringAsFixed(2),
          list[i].marginPercent.toStringAsFixed(1),
        ],
      [
        '',
        'Total',
        tUnits.toStringAsFixed(2),
        tRevenue.toStringAsFixed(2),
        tDiscount.toStringAsFixed(2),
        tProfit.toStringAsFixed(2),
        tMargin.toStringAsFixed(1),
      ],
    ]);
  }

  /// [payables]: same layout for aged purchase bills (bill no. / supplier).
  static String exportAgedReceivablesCsv(List<AgedReceivable> list,
      {bool payables = false}) {
    final total = list.fold<double>(0, (a, r) => a + r.outstanding);
    return buildQuotedCsv([
      payables
          ? ['Bill No', 'Supplier', 'Outstanding', 'Days Overdue']
          : ['Invoice Number', 'Customer', 'Outstanding', 'Days Overdue'],
      for (final r in list)
        [
          r.documentNumber,
          r.customerName,
          r.outstanding.toStringAsFixed(2),
          r.hasNoDueDate ? '' : r.daysOverdue,
        ],
      ['Total', '', total.toStringAsFixed(2), ''],
    ]);
  }

  static String exportAgedReceivableSummaryCsv(
      List<AgedReceivableSummaryRow> list,
      {bool payables = false}) {
    double c = 0, a30 = 0, a60 = 0, a90 = 0, a90p = 0, nd = 0, t = 0;
    for (final r in list) {
      c += r.current;
      a30 += r.d0to30;
      a60 += r.d31to60;
      a90 += r.d61to90;
      a90p += r.d90plus;
      nd += r.noDueDate;
      t += r.total;
    }
    return buildQuotedCsv([
      [
        payables ? 'Supplier' : 'Customer',
        'Current',
        '0-30',
        '31-60',
        '61-90',
        '90+',
        'No Due Date',
        'Total'
      ],
      for (final r in list)
        [
          r.customerName,
          r.current.toStringAsFixed(2),
          r.d0to30.toStringAsFixed(2),
          r.d31to60.toStringAsFixed(2),
          r.d61to90.toStringAsFixed(2),
          r.d90plus.toStringAsFixed(2),
          r.noDueDate.toStringAsFixed(2),
          r.total.toStringAsFixed(2),
        ],
      [
        'Total',
        c.toStringAsFixed(2),
        a30.toStringAsFixed(2),
        a60.toStringAsFixed(2),
        a90.toStringAsFixed(2),
        a90p.toStringAsFixed(2),
        nd.toStringAsFixed(2),
        t.toStringAsFixed(2),
      ],
    ]);
  }

  static String exportTaxCsv(List<TaxBucket> list, {bool showGst = false}) {
    final tTaxable = list.fold<double>(0, (a, b) => a + b.taxableAmount);
    final tTax = list.fold<double>(0, (a, b) => a + b.taxCollected);
    final tGross = list.fold<double>(0, (a, b) => a + b.gross);
    final tCgst = list.fold<double>(0, (a, b) => a + b.cgst);
    final tIgst = list.fold<double>(0, (a, b) => a + b.igst);
    return buildQuotedCsv([
      ['Tax Rate (%)', 'Taxable Amount', if (showGst) ...['CGST', 'SGST', 'IGST'], 'Tax', 'Gross'],
      for (final b in list)
        [
          b.rate.toStringAsFixed(b.rate % 1 == 0 ? 0 : 1),
          b.taxableAmount.toStringAsFixed(2),
          if (showGst) ...[
            b.cgst.toStringAsFixed(2),
            b.sgst.toStringAsFixed(2),
            b.igst.toStringAsFixed(2),
          ],
          b.taxCollected.toStringAsFixed(2),
          b.gross.toStringAsFixed(2),
        ],
      [
        'Total',
        tTaxable.toStringAsFixed(2),
        if (showGst) ...[
          tCgst.toStringAsFixed(2),
          tCgst.toStringAsFixed(2),
          tIgst.toStringAsFixed(2),
        ],
        tTax.toStringAsFixed(2),
        tGross.toStringAsFixed(2),
      ],
    ]);
  }

  // ── 9. Invoice status list ─────────────────────────────────────────────────

  static Future<List<InvoiceStatusRow>> getInvoiceStatusList(
    DateTime from,
    DateTime to, {
    String? currencyCode,
  }) async {
    final rows = await _loadRows(
      from: from,
      to: to,
      currencyCode: currencyCode,
    );
    final now = DateTime.now();
    final result = rows.map((r) {
      final dueDate = r.dueDate != null ? DateTime.tryParse(r.dueDate!) : null;
      final noDueDate = r.dueDate == null;
      final daysOverdue =
          InvoiceCalculator.daysOverdue(dueDate: dueDate, asOf: now);

      final status = switch (
          InvoiceCalculator.paymentStatus(
              total: r.total, paid: r.paid + r.writtenOff)) {
        PaymentStatus.paid => 'Paid',
        PaymentStatus.partial => 'Partial',
        PaymentStatus.unpaid => 'Unpaid',
      };

      final isOverdue = InvoiceCalculator.isOverdue(
        dueDate: dueDate,
        outstanding: r.outstanding,
        asOf: now,
      );

      return InvoiceStatusRow(
        invoiceNumber: r.number,
        date: r.date,
        dueDate: r.dueDate,
        customerName: r.customerName,
        total: r.total,
        paid: r.paid,
        outstanding: r.outstanding,
        daysOverdue: daysOverdue,
        hasNoDueDate: noDueDate,
        status: status,
        isOverdue: isOverdue,
      );
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    return result;
  }

  static String exportInvoiceStatusCsv(List<InvoiceStatusRow> list) {
    final tTotal = list.fold<double>(0, (a, r) => a + r.total);
    final tPaid = list.fold<double>(0, (a, r) => a + r.paid);
    final tOutstanding = list.fold<double>(0, (a, r) => a + r.outstanding);
    return buildQuotedCsv([
      [
        'Date',
        'Invoice Number',
        'Customer',
        'Total',
        'Paid',
        'Outstanding',
        'Status',
        'Days Overdue',
      ],
      for (final r in list)
        [
          r.date,
          r.invoiceNumber,
          r.customerName,
          r.total.toStringAsFixed(2),
          r.paid.toStringAsFixed(2),
          r.outstanding.toStringAsFixed(2),
          r.status,
          r.hasNoDueDate ? '' : r.daysOverdue,
        ],
      [
        'Total',
        '',
        '',
        tTotal.toStringAsFixed(2),
        tPaid.toStringAsFixed(2),
        tOutstanding.toStringAsFixed(2),
        '',
        '',
      ],
    ]);
  }

  // ── PDF export ──────────────────────────────────────────────────────────────

  static Future<Uint8List> exportDailyReportPdf(
    List<DailyLine> lines, {
    required String currencySymbol,
    required String dateRangeLabel,
    bool showFooterBranding = true,
    bool cashUpi = false,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    String fmtDate(String v) {
      final d = DateTime.tryParse(v);
      return d == null ? v : DateFormat(dateFmt).format(d);
    }

    final inv = [for (final l in lines) if (!l.exchange) l.d];
    final exc = [for (final l in lines) if (l.exchange) l.d];
    final totalInvoices = inv.fold<int>(0, (a, d) => a + d.invoiceCount);
    final totalSales = inv.fold<double>(0, (a, d) => a + d.billed);
    final totalCogs = inv.fold<double>(0, (a, d) => a + d.cogs);
    final totalProfit = totalSales - totalCogs;
    final totalMargin = totalSales == 0 ? 0.0 : (totalProfit / totalSales) * 100;
    final paidCash = inv.fold<double>(0, (a, d) => a + d.paidCash);
    final paidUpi = inv.fold<double>(0, (a, d) => a + d.paidUpi);
    final totalCash = exc.fold<double>(0, (a, d) => a + d.cash);
    final totalUpi = exc.fold<double>(0, (a, d) => a + d.upiBank);
    final totalTxns = exc.fold<int>(0, (a, d) => a + d.exchangeCount);
    final totalFees = exc.fold<double>(0, (a, d) => a + d.serviceIncome);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company, title: 'DAILY SALES & PROFIT REPORT', generatedOn: generatedOn),
            pw.Text(dateRangeLabel,
                style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(fontSize: PdfLayout.footerBrandingFontSize, color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            defaultColumnWidth: MeasuredOnceColumnWidth(),
            headers: cashUpi
                ? ['SL', 'Date', 'Type', 'Count', 'Sales', 'COGS', 'Profit',
                    'Margin %', 'Cash', 'UPI/Bank']
                : ['SL', 'Date', 'Invoices', 'Sales', 'COGS', 'Profit',
                    'Margin %'],
            data: List<List<String>>.generate(lines.length, (i) => [
                  '${i + 1}',
                  fmtDate(lines[i].d.date),
                  ..._dailyLineCells(lines[i], cashUpi, money,
                      (v) => '${v.toStringAsFixed(1)}%'),
                ]),
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9, color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              0: pw.Alignment.centerRight,
              1: pw.Alignment.centerLeft,
              2: cashUpi ? pw.Alignment.centerLeft : pw.Alignment.centerRight,
              3: pw.Alignment.centerRight,
              4: pw.Alignment.centerRight,
              5: pw.Alignment.centerRight,
              6: pw.Alignment.centerRight,
              7: pw.Alignment.centerRight,
              8: pw.Alignment.centerRight,
              9: pw.Alignment.centerRight,
            },
            cellHeight: 22,
            oddRowDecoration: const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
          pw.SizedBox(height: 12),
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey100,
              borderRadius: pw.BorderRadius.circular(4),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                if (inv.isNotEmpty || exc.isEmpty)
                  pw.Text(
                    'Invoices: $totalInvoices   Sales: ${money(totalSales)}   '
                    'COGS: ${money(totalCogs)}   Profit: ${money(totalProfit)}   '
                    'Margin: ${totalMargin.toStringAsFixed(1)}%'
                    '${cashUpi ? '   Cash: ${money(paidCash)}   UPI/Bank: ${money(paidUpi)}' : ''}',
                    style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                  ),
                if (exc.isNotEmpty)
                  pw.Text(
                    'Cash exchange — Txns: $totalTxns   Service fee: ${money(totalFees)}   '
                    'Cash: ${money(totalCash)}   UPI/Bank: ${money(totalUpi)}',
                    style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                  ),
                if (inv.isNotEmpty && exc.isNotEmpty)
                  pw.Text(
                    'Total profit: ${money(totalProfit + totalFees)}',
                    style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    return doc.save();
  }

  /// Written Off: every bad-debt write-off in the range, with totals.
  static Future<Uint8List> exportWriteOffsPdf(
    List<WriteOffRow> rows, {
    required String currencySymbol,
    required String dateRangeLabel,
    bool showFooterBranding = true,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    String fmtDate(String v) {
      final d = DateTime.tryParse(v);
      return d == null ? v : DateFormat(dateFmt).format(d);
    }

    double sum(double Function(WriteOffRow) f) =>
        rows.fold(0.0, (a, r) => a + f(r));
    final headers = ['Written off on', 'Invoice', 'Bill date', 'Customer',
      'Total', 'Paid', 'Written off', 'Reason'];
    const left = {0, 1, 2, 3, 7};
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company,
                title: 'WRITTEN OFF REPORT',
                generatedOn: generatedOn),
            pw.Text('Bad debts / unrecoverable balances  •  $dateRangeLabel',
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize,
                color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            defaultColumnWidth: MeasuredOnceColumnWidth(),
            headers: headers,
            data: [
              for (final r in rows)
                [
                  fmtDate(r.date),
                  r.invoiceNumber,
                  fmtDate(r.invoiceDate),
                  r.customerName,
                  money(r.total),
                  money(r.paid),
                  money(r.writtenOff),
                  r.reason,
                ],
              [
                'Total (${rows.length})', '', '', '',
                money(sum((r) => r.total)),
                money(sum((r) => r.paid)),
                money(sum((r) => r.writtenOff)),
                '',
              ],
            ],
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
                color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration:
                const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              for (var i = 0; i < headers.length; i++)
                i: left.contains(i)
                    ? pw.Alignment.centerLeft
                    : pw.Alignment.centerRight,
            },
            cellHeight: 22,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
        ],
      ),
    );
    return doc.save();
  }

  /// Collections: money received per day (payment date), then every payment.
  static Future<Uint8List> exportCollectionsPdf(
    Collections c, {
    required String currencySymbol,
    required String dateRangeLabel,
    bool showFooterBranding = true,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    String fmtDate(String v) {
      final d = DateTime.tryParse(v);
      return d == null ? v : DateFormat(dateFmt).format(d);
    }

    pw.Widget table(List<String> headers, List<List<String>> data,
            Set<int> leftCols) =>
        pw.TableHelper.fromTextArray(
          defaultColumnWidth: MeasuredOnceColumnWidth(),
          headers: headers,
          data: data,
          headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 9,
              color: PdfColors.white),
          cellStyle: const pw.TextStyle(fontSize: 9),
          headerDecoration:
              const pw.BoxDecoration(color: PdfReportHeader.accentColor),
          cellAlignments: {
            for (var i = 0; i < headers.length; i++)
              i: leftCols.contains(i)
                  ? pw.Alignment.centerLeft
                  : pw.Alignment.centerRight,
          },
          cellHeight: 22,
          oddRowDecoration:
              const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
        );

    final days = c.days;
    final methods = c.byMethod.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company,
                title: 'COLLECTIONS REPORT',
                generatedOn: generatedOn),
            pw.Text(dateRangeLabel,
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize,
                color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey100,
              borderRadius: pw.BorderRadius.circular(4),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Payments: ${c.payments.length}   Received: ${money(c.received)}   '
                  'Refunds: ${money(c.refunds)}   Net received: ${money(c.net)}',
                  style: pw.TextStyle(
                      fontSize: 10, fontWeight: pw.FontWeight.bold),
                ),
                if (methods.isNotEmpty)
                  pw.Text(
                    methods.map((e) => '${e.key}: ${money(e.value)}').join('   '),
                    style: const pw.TextStyle(fontSize: 9),
                  ),
              ],
            ),
          ),
          pw.SizedBox(height: 12),
          // One column per method used in the period, largest first.
          table(
            ['Date', 'Payments', for (final e in methods) e.key, 'Received',
              'Refunds', 'Net'],
            [
              for (final d in days)
                [
                  fmtDate(d.date),
                  '${d.count}',
                  for (final e in methods)
                    d.byMethod[e.key] == null ? '-' : money(d.byMethod[e.key]!),
                  money(d.received),
                  money(d.refunds),
                  money(d.net),
                ],
            ],
            {0},
          ),
          if (c.payments.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            pw.Text('Payments',
                style: pw.TextStyle(
                    fontSize: 11, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 6),
            table(
              ['Date', 'Receipt', 'Invoice', 'Bill date', 'Customer',
                'Method', 'Amount'],
              [
                for (final p in c.payments)
                  [
                    fmtDate(p.datePaid),
                    p.receiptNumber,
                    p.invoiceNumber,
                    fmtDate(p.invoiceDate),
                    p.customerName,
                    p.method,
                    money(p.amount),
                  ],
              ],
              {0, 1, 2, 3, 4, 5},
            ),
          ],
        ],
      ),
    );
    return doc.save();
  }

  static Future<Uint8List> exportRevenueReportPdf(
    List<MonthlyPoint> trend,
    RevenueKpi kpi, {
    required String currencySymbol,
    required String dateRangeLabel,
    bool showFooterBranding = true,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    String monthLabel(String m) {
      final d = DateTime.tryParse('$m-01');
      return d == null ? m : DateFormat('MMM yyyy').format(d);
    }

    final tInvoices = trend.fold<int>(0, (a, p) => a + p.invoiceCount);
    final tBilled = trend.fold<double>(0, (a, p) => a + p.billed);
    final tCollected = trend.fold<double>(0, (a, p) => a + p.collected);
    final tOutstanding = trend.fold<double>(0, (a, p) => a + p.outstanding);
    final tCogs = trend.fold<double>(0, (a, p) => a + p.cogs);
    final tProfit = trend.fold<double>(0, (a, p) => a + p.profit);
    final tNet = trend.fold<double>(0, (a, p) => a + p.netSales);
    final tMargin = tNet == 0 ? 0.0 : (tProfit / tNet) * 100;

    pw.Widget kpiTile(String label, String value) => pw.Expanded(
          child: pw.Container(
            padding: const pw.EdgeInsets.all(8),
            margin: const pw.EdgeInsets.only(right: 6),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey100,
              borderRadius: pw.BorderRadius.circular(4),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(label,
                    style: const pw.TextStyle(
                        fontSize: 8, color: PdfColors.grey700)),
                pw.SizedBox(height: 2),
                pw.Text(value,
                    style: pw.TextStyle(
                        fontSize: 10, fontWeight: pw.FontWeight.bold)),
              ],
            ),
          ),
        );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company,
                title: 'REVENUE REPORT',
                generatedOn: generatedOn),
            pw.Text(dateRangeLabel,
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize,
                color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.Row(children: [
            kpiTile('Total Billed', money(kpi.billed)),
            kpiTile('Total Collected', money(kpi.collected)),
            kpiTile('Outstanding', money(kpi.outstanding)),
          ]),
          pw.SizedBox(height: 6),
          pw.Row(children: [
            kpiTile('Avg Invoice Value', money(kpi.avgInvoiceValue)),
            kpiTile('Total Profit', money(kpi.profit)),
            kpiTile('Realized Profit', money(kpi.realizedProfit)),
          ]),
          pw.SizedBox(height: 16),
          pw.TableHelper.fromTextArray(
            headers: [
              'Month',
              'Invoices',
              'Billed',
              'Collected',
              'Outstanding',
              'COGS',
              'Gross Profit',
              'Margin %'
            ],
            data: [
              for (final p in trend)
                [
                  monthLabel(p.month),
                  '${p.invoiceCount}',
                  money(p.billed),
                  money(p.collected),
                  money(p.outstanding),
                  money(p.cogs),
                  money(p.profit),
                  '${p.marginPercent.toStringAsFixed(1)}%',
                ],
              [
                'Total',
                '$tInvoices',
                money(tBilled),
                money(tCollected),
                money(tOutstanding),
                money(tCogs),
                money(tProfit),
                '${tMargin.toStringAsFixed(1)}%',
              ],
            ],
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
                color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration:
                const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              0: pw.Alignment.centerLeft,
              1: pw.Alignment.centerRight,
              2: pw.Alignment.centerRight,
              3: pw.Alignment.centerRight,
              4: pw.Alignment.centerRight,
              5: pw.Alignment.centerRight,
              6: pw.Alignment.centerRight,
              7: pw.Alignment.centerRight,
            },
            cellHeight: 22,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
        ],
      ),
    );
    return doc.save();
  }

  static Future<Uint8List> exportAgedReceivablesPdf(
    List<AgedReceivableSummaryRow> summary,
    List<AgedReceivable> detail, {
    required String currencySymbol,
    required String asOfLabel,
    bool showFooterBranding = true,
    bool payables = false, // aged purchase bills: supplier / bill no.
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());
    final party = payables ? 'Supplier' : 'Customer';

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';

    double sc = 0, s30 = 0, s60 = 0, s90 = 0, s90p = 0, snd = 0, st = 0;
    for (final r in summary) {
      sc += r.current;
      s30 += r.d0to30;
      s60 += r.d31to60;
      s90 += r.d61to90;
      s90p += r.d90plus;
      snd += r.noDueDate;
      st += r.total;
    }
    final detailTotal = detail.fold<double>(0, (a, r) => a + r.outstanding);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company,
                title: payables
                    ? 'ACCOUNTS PAYABLE AGING'
                    : 'ACCOUNTS RECEIVABLE AGING',
                generatedOn: generatedOn),
            pw.Text(asOfLabel,
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize,
                color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.Text('Summary by ${party.toLowerCase()}',
              style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            defaultColumnWidth: MeasuredOnceColumnWidth(),
            headers: [
              party,
              'Current',
              '0-30',
              '31-60',
              '61-90',
              '90+',
              'No Due Date',
              'Total'
            ],
            data: [
              for (final r in summary)
                [
                  r.customerName,
                  money(r.current),
                  money(r.d0to30),
                  money(r.d31to60),
                  money(r.d61to90),
                  money(r.d90plus),
                  money(r.noDueDate),
                  money(r.total),
                ],
              [
                'Total',
                money(sc),
                money(s30),
                money(s60),
                money(s90),
                money(s90p),
                money(snd),
                money(st),
              ],
            ],
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 8,
                color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 8),
            headerDecoration:
                const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              0: pw.Alignment.centerLeft,
              for (var i = 1; i <= 7; i++) i: pw.Alignment.centerRight,
            },
            cellHeight: 20,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
          pw.SizedBox(height: 18),
          pw.Text(payables ? 'Detail by bill' : 'Detail by invoice',
              style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            defaultColumnWidth: MeasuredOnceColumnWidth(),
            headers: [
              party,
              payables ? 'Bill No' : 'Invoice Number',
              'Outstanding',
              'Days Overdue'
            ],
            data: [
              for (final r in detail)
                [
                  r.customerName,
                  r.documentNumber,
                  money(r.outstanding),
                  r.hasNoDueDate ? '-' : '${r.daysOverdue}',
                ],
              ['Total', '', money(detailTotal), ''],
            ],
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
                color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration:
                const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              0: pw.Alignment.centerLeft,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerRight,
              3: pw.Alignment.centerRight,
            },
            cellHeight: 22,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
        ],
      ),
    );
    return doc.save();
  }

  static Future<Uint8List> exportTaxReportPdf(
    List<TaxBucket> buckets, {
    required String currencySymbol,
    required String dateRangeLabel,
    bool showFooterBranding = true,
    bool showGst = false,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    final tTaxable = buckets.fold<double>(0, (a, b) => a + b.taxableAmount);
    final tTax = buckets.fold<double>(0, (a, b) => a + b.taxCollected);
    final tGross = buckets.fold<double>(0, (a, b) => a + b.gross);
    final tCgst = buckets.fold<double>(0, (a, b) => a + b.cgst);
    final tIgst = buckets.fold<double>(0, (a, b) => a + b.igst);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company,
                title: 'TAX REPORT',
                generatedOn: generatedOn),
            pw.Text(dateRangeLabel,
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey700)),
            pw.Text(
                'Accrual basis — tax charged on invoices dated in this period, '
                'before payment.',
                style: const pw.TextStyle(
                    fontSize: 8, color: PdfColors.grey600)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize,
                color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            headers: ['Tax Rate', 'Taxable Amount', if (showGst) ...['CGST', 'SGST', 'IGST'], 'Tax', 'Gross'],
            data: [
              for (final b in buckets)
                [
                  '${b.rate.toStringAsFixed(b.rate % 1 == 0 ? 0 : 1)}%',
                  money(b.taxableAmount),
                  if (showGst) ...[money(b.cgst), money(b.sgst), money(b.igst)],
                  money(b.taxCollected),
                  money(b.gross),
                ],
              [
                'Total',
                money(tTaxable),
                if (showGst) ...[money(tCgst), money(tCgst), money(tIgst)],
                money(tTax),
                money(tGross),
              ],
            ],
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
                color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration:
                const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              0: pw.Alignment.centerLeft,
              for (var c = 1; c < (showGst ? 7 : 4); c++)
                c: pw.Alignment.centerRight,
            },
            cellHeight: 22,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
        ],
      ),
    );
    return doc.save();
  }

  static Future<Uint8List> exportTopCustomersPdf(
    List<TopCustomer> list, {
    required String currencySymbol,
    required String dateRangeLabel,
    bool showFooterBranding = true,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    final tInvoices = list.fold<int>(0, (a, c) => a + c.invoiceCount);
    final tBilled = list.fold<double>(0, (a, c) => a + c.billed);
    final tCollected = list.fold<double>(0, (a, c) => a + c.collected);
    final tOutstanding = list.fold<double>(0, (a, c) => a + c.outstanding);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company,
                title: 'CUSTOMER OVERVIEW',
                generatedOn: generatedOn),
            pw.Text(dateRangeLabel,
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize,
                color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            defaultColumnWidth: MeasuredOnceColumnWidth(),
            headers: [
              'SL',
              'Customer',
              'Invoices',
              'Billed',
              'Collected',
              'Outstanding'
            ],
            data: [
              for (var i = 0; i < list.length; i++)
                [
                  '${i + 1}',
                  list[i].name,
                  '${list[i].invoiceCount}',
                  money(list[i].billed),
                  money(list[i].collected),
                  money(list[i].outstanding),
                ],
              [
                '',
                'Total',
                '$tInvoices',
                money(tBilled),
                money(tCollected),
                money(tOutstanding),
              ],
            ],
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
                color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration:
                const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              0: pw.Alignment.centerRight,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerRight,
              3: pw.Alignment.centerRight,
              4: pw.Alignment.centerRight,
              5: pw.Alignment.centerRight,
            },
            cellHeight: 22,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
        ],
      ),
    );
    return doc.save();
  }

  static Future<Uint8List> exportTopProductsPdf(
    List<TopProduct> list, {
    required String currencySymbol,
    required String dateRangeLabel,
    bool rankByProfit = false,
    bool showFooterBranding = true,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    final tUnits = list.fold<double>(0, (a, p) => a + p.unitsSold);
    final tRevenue = list.fold<double>(0, (a, p) => a + p.revenue);
    final tDiscount = list.fold<double>(0, (a, p) => a + p.discountGiven);
    final tProfit = list.fold<double>(0, (a, p) => a + p.profit);
    final tMargin = tRevenue == 0 ? 0.0 : (tProfit / tRevenue) * 100;

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company,
                title: 'PRODUCT PERFORMANCE',
                generatedOn: generatedOn),
            pw.Text(
                '$dateRangeLabel   •   Ranked by '
                '${rankByProfit ? 'profit' : 'revenue'}',
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize,
                color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            defaultColumnWidth: MeasuredOnceColumnWidth(),
            headers: [
              'SL',
              'Product',
              'Units Sold',
              'Revenue',
              'Discount Given',
              'Profit',
              'Margin %'
            ],
            data: [
              for (var i = 0; i < list.length; i++)
                [
                  '${i + 1}',
                  list[i].name,
                  list[i].unitsSold.toStringAsFixed(2),
                  money(list[i].revenue),
                  money(list[i].discountGiven),
                  money(list[i].profit),
                  '${list[i].marginPercent.toStringAsFixed(1)}%',
                ],
              [
                '',
                'Total',
                tUnits.toStringAsFixed(2),
                money(tRevenue),
                money(tDiscount),
                money(tProfit),
                '${tMargin.toStringAsFixed(1)}%',
              ],
            ],
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
                color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration:
                const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              0: pw.Alignment.centerRight,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerRight,
              3: pw.Alignment.centerRight,
              4: pw.Alignment.centerRight,
              5: pw.Alignment.centerRight,
              6: pw.Alignment.centerRight,
            },
            cellHeight: 22,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
        ],
      ),
    );
    return doc.save();
  }

  static Future<Uint8List> exportInvoiceStatusPdf(
    List<InvoiceStatusRow> list, {
    required String currencySymbol,
    required String dateRangeLabel,
    bool showFooterBranding = true,
  }) async {
    final theme = await PdfFontService.loadTheme();
    final doc = pw.Document(theme: theme);
    final company = await BackendServices.companyInfo.getCompanyInfo();
    final dateFmt = (await BackendServices.settings.getDateFormat()).key;
    final generatedOn = DateFormat(dateFmt).format(DateTime.now());

    String money(double v) => '$currencySymbol ${v.toStringAsFixed(2)}';
    String fmtDate(String v) {
      final d = DateTime.tryParse(v);
      return d == null ? v : DateFormat(dateFmt).format(d);
    }

    final tTotal = list.fold<double>(0, (a, r) => a + r.total);
    final tPaid = list.fold<double>(0, (a, r) => a + r.paid);
    final tOutstanding = list.fold<double>(0, (a, r) => a + r.outstanding);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            PdfReportHeader.build(
                company: company,
                title: 'INVOICE STATUS',
                generatedOn: generatedOn),
            pw.Text(dateRangeLabel,
                style: const pw.TextStyle(
                    fontSize: 10, color: PdfColors.grey700)),
            pw.SizedBox(height: 12),
          ],
        ),
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 16),
          child: pw.Text(
            showFooterBranding
                ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
                : "Page ${context.pageNumber} of ${context.pagesCount}",
            style: pw.TextStyle(
                fontSize: PdfLayout.footerBrandingFontSize,
                color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            defaultColumnWidth: MeasuredOnceColumnWidth(),
            headers: [
              'SL',
              'Date',
              'Invoice Number',
              'Customer',
              'Total',
              'Paid',
              'Outstanding',
              'Status'
            ],
            data: [
              for (var i = 0; i < list.length; i++)
                [
                  '${i + 1}',
                  fmtDate(list[i].date),
                  list[i].invoiceNumber,
                  list[i].customerName,
                  money(list[i].total),
                  money(list[i].paid),
                  money(list[i].outstanding),
                  list[i].status,
                ],
              [
                '',
                '',
                '',
                'Total',
                money(tTotal),
                money(tPaid),
                money(tOutstanding),
                '',
              ],
            ],
            headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 8,
                color: PdfColors.white),
            cellStyle: const pw.TextStyle(fontSize: 8),
            headerDecoration:
                const pw.BoxDecoration(color: PdfReportHeader.accentColor),
            cellAlignments: {
              0: pw.Alignment.centerRight,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerLeft,
              3: pw.Alignment.centerLeft,
              4: pw.Alignment.centerRight,
              5: pw.Alignment.centerRight,
              6: pw.Alignment.centerRight,
              7: pw.Alignment.centerRight,
            },
            cellHeight: 20,
            oddRowDecoration:
                const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8FAFC)),
          ),
        ],
      ),
    );
    return doc.save();
  }
}
