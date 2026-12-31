class RevenueKpi {
  final int invoiceCount;
  final double billed;
  final double collected;
  final double outstanding;
  final double avgInvoiceValue;
  final double profit;
  // Profit scaled by each invoice's collected fraction — the realized
  // (cash-basis) counterpart to [profit].
  final double realizedProfit;

  const RevenueKpi({
    required this.invoiceCount,
    required this.billed,
    required this.collected,
    required this.outstanding,
    required this.avgInvoiceValue,
    this.profit = 0.0,
    this.realizedProfit = 0.0,
  });

  static const RevenueKpi empty = RevenueKpi(
    invoiceCount: 0,
    billed: 0,
    collected: 0,
    outstanding: 0,
    avgInvoiceValue: 0,
  );
}

class MonthlyPoint {
  final String month;
  final double billed;
  final double collected;
  final double profit;
  final int invoiceCount;
  final double netSales;
  final double cogs;
  final double outstanding;

  const MonthlyPoint({
    required this.month,
    required this.billed,
    required this.collected,
    this.profit = 0.0,
    this.invoiceCount = 0,
    this.netSales = 0.0,
    this.cogs = 0.0,
    this.outstanding = 0.0,
  });

  double get marginPercent =>
      netSales == 0 ? 0.0 : (profit / netSales) * 100;
}

class DailyPoint {
  final String date;
  final int invoiceCount;
  final double billed;
  final double cogs;
  // Cash/UPI exchange feature (0 when it's off). cash / upiBank: net change
  // from ledger movements (exchanges, expenses, ...); paidCash / paidUpi:
  // invoice payments received. Together = the accounts' net change that day.
  final double cash;
  final double upiBank;
  final double paidCash;
  final double paidUpi;
  // Exchange service fees that day and number of exchanges.
  final double serviceIncome;
  final int exchangeCount;

  const DailyPoint({
    required this.date,
    required this.invoiceCount,
    required this.billed,
    this.cogs = 0.0,
    this.cash = 0.0,
    this.upiBank = 0.0,
    this.paidCash = 0.0,
    this.paidUpi = 0.0,
    this.serviceIncome = 0.0,
    this.exchangeCount = 0,
  });

  double get profit => billed - cogs;

  /// Invoice profit plus exchange service fees.
  double get totalProfit => profit + serviceIncome;

  double get marginPercent => billed == 0 ? 0.0 : (profit / billed) * 100;

  bool get hasInvoiceActivity =>
      invoiceCount > 0 || paidCash != 0 || paidUpi != 0;

  bool get hasExchangeActivity =>
      exchangeCount > 0 || cash != 0 || upiBank != 0 || serviceIncome != 0;
}

/// One Daily Report table line: a day's invoices, or its cash-exchange
/// ledger activity ([exchange]).
typedef DailyLine = ({DailyPoint d, bool exchange});

/// One payment received, for the Collections report (payment-date basis).
class CollectionPayment {
  final String datePaid; // yyyy-MM-dd
  final String invoiceId;
  final String invoiceNumber;
  final String invoiceDate; // yyyy-MM-dd
  final String receiptNumber;
  final String customerName;
  final String method;
  final double amount;

  const CollectionPayment({
    required this.datePaid,
    required this.invoiceId,
    required this.invoiceNumber,
    required this.invoiceDate,
    required this.receiptNumber,
    required this.customerName,
    required this.method,
    required this.amount,
  });

  /// Paid on a later day than the bill was made.
  bool get isEarlierBill => invoiceDate.compareTo(datePaid) < 0;
}

/// One day of the Collections report.
class CollectionDay {
  final String date; // yyyy-MM-dd
  final int count;
  final double received;
  final double refunds;
  final Map<String, double> byMethod; // payment method → received that day

  const CollectionDay({
    required this.date,
    required this.count,
    required this.received,
    required this.refunds,
    this.byMethod = const {},
  });

  double get net => received - refunds;
}

/// Money actually received in a period: payments by the day they were
/// received (whatever the bill's date) and refunds by the day paid out.
class Collections {
  final List<CollectionPayment> payments;
  final Map<String, double> refundsByDay; // yyyy-MM-dd → refunded

  const Collections({required this.payments, required this.refundsByDay});

  double get received => payments.fold(0.0, (s, p) => s + p.amount);
  double get refunds => refundsByDay.values.fold(0.0, (s, v) => s + v);
  double get net => received - refunds;

  Map<String, double> get byMethod {
    final m = <String, double>{};
    for (final p in payments) {
      m[p.method] = (m[p.method] ?? 0) + p.amount;
    }
    return m;
  }

  List<CollectionDay> get days {
    final count = <String, int>{};
    final received = <String, double>{};
    final methods = <String, Map<String, double>>{};
    for (final p in payments) {
      count[p.datePaid] = (count[p.datePaid] ?? 0) + 1;
      received[p.datePaid] = (received[p.datePaid] ?? 0) + p.amount;
      final m = methods[p.datePaid] ??= {};
      m[p.method] = (m[p.method] ?? 0) + p.amount;
    }
    final dates = {...received.keys, ...refundsByDay.keys}.toList()..sort();
    return [
      for (final d in dates)
        CollectionDay(
          date: d,
          count: count[d] ?? 0,
          received: received[d] ?? 0,
          refunds: refundsByDay[d] ?? 0,
          byMethod: methods[d] ?? const {},
        ),
    ];
  }
}

/// One bad-debt write-off, for the Written Off report.
class WriteOffRow {
  final String date; // write-off date, yyyy-MM-dd
  final String invoiceId;
  final String invoiceNumber;
  final String invoiceDate; // yyyy-MM-dd
  final String customerName;
  final double total;
  final double paid; // settled before the write-off
  final double writtenOff;
  final String reason;

  const WriteOffRow({
    required this.date,
    required this.invoiceId,
    required this.invoiceNumber,
    required this.invoiceDate,
    required this.customerName,
    required this.total,
    required this.paid,
    required this.writtenOff,
    required this.reason,
  });
}

class StatusBreakdown {
  final int paid;
  final int partial;
  final int unpaid;

  const StatusBreakdown({
    required this.paid,
    required this.partial,
    required this.unpaid,
  });

  int get total => paid + partial + unpaid;

  static const StatusBreakdown empty =
      StatusBreakdown(paid: 0, partial: 0, unpaid: 0);
}

class AgedReceivable {
  final String documentNumber; // invoice, or supplier bill in payables
  final String customerName;
  final double outstanding;
  final int daysOverdue;
  final bool hasNoDueDate;

  const AgedReceivable({
    required this.documentNumber,
    required this.customerName,
    required this.outstanding,
    required this.daysOverdue,
    this.hasNoDueDate = false,
  });
}

/// One customer's outstanding balance split into aging buckets, for the
/// A/R Aging Summary. Bucket boundaries match [AgedReceivable]'s detail rows.
class AgedReceivableSummaryRow {
  final String customerName;
  final double current;
  final double d0to30;
  final double d31to60;
  final double d61to90;
  final double d90plus;
  final double noDueDate;

  const AgedReceivableSummaryRow({
    required this.customerName,
    this.current = 0.0,
    this.d0to30 = 0.0,
    this.d31to60 = 0.0,
    this.d61to90 = 0.0,
    this.d90plus = 0.0,
    this.noDueDate = 0.0,
  });

  double get total =>
      current + d0to30 + d31to60 + d61to90 + d90plus + noDueDate;
}

class TaxBucket {
  final double rate;
  final double taxCollected;
  final double taxableAmount;
  final double igst; // India: tax on interstate invoices; the rest is CGST + SGST

  const TaxBucket({
    required this.rate,
    required this.taxCollected,
    this.taxableAmount = 0.0,
    this.igst = 0.0,
  });

  double get gross => taxableAmount + taxCollected;
  double get cgst => (taxCollected - igst) / 2;
  double get sgst => cgst;
}

/// One HSN × unit × rate line of the GST HSN summary (GSTR-1 Table 12).
class HsnSummaryRow {
  final bool b2b; // customer had a GSTIN
  final String hsn;
  final String unit;
  final double rate;
  final double quantity;
  final double taxable;
  final double igst;
  final double cgst; // SGST is the same amount
  final Set<String> invalidGstinCustomers; // B2B customers whose GSTIN fails the format check

  const HsnSummaryRow({
    required this.b2b,
    required this.hsn,
    required this.unit,
    required this.rate,
    required this.quantity,
    required this.taxable,
    required this.igst,
    required this.cgst,
    this.invalidGstinCustomers = const {},
  });

  double get sgst => cgst;
  double get totalValue => taxable + igst + cgst + sgst;
}

/// Number range of one document type issued in a period (GSTR-1 Table 13).
class DocumentIssuedRow {
  final String type; // 'Invoice' | 'Credit Note' | 'Debit Note'
  final String from;
  final String to;
  final int total;
  final int cancelled;

  const DocumentIssuedRow({
    required this.type,
    required this.from,
    required this.to,
    required this.total,
    required this.cancelled,
  });

  int get netIssued => total - cancelled;
}

class TopCustomer {
  final String name;
  final int invoiceCount;
  final double billed;
  final double collected;
  final double outstanding;

  const TopCustomer({
    required this.name,
    required this.invoiceCount,
    required this.billed,
    required this.collected,
    required this.outstanding,
  });
}

class CustomerStatementCustomer {
  final String key;
  final String name;
  final int invoiceCount;

  const CustomerStatementCustomer({
    required this.key,
    required this.name,
    required this.invoiceCount,
  });
}

class CustomerStatementLine {
  final String date;
  final String type;
  final String reference;
  final String description;
  final double debit;
  final double credit;
  final double balance;

  const CustomerStatementLine({
    required this.date,
    required this.type,
    required this.reference,
    required this.description,
    required this.debit,
    required this.credit,
    required this.balance,
  });
}

class CustomerStatement {
  final String customerKey;
  final String customerName;
  final String currencyCode;
  final String currencySymbol;
  final double openingBalance;
  final double invoiced;
  final double paid;
  final double closingBalance;
  final double overdueBalance;
  final List<CustomerStatementLine> lines;

  const CustomerStatement({
    required this.customerKey,
    required this.customerName,
    required this.currencyCode,
    required this.currencySymbol,
    required this.openingBalance,
    required this.invoiced,
    required this.paid,
    required this.closingBalance,
    required this.overdueBalance,
    required this.lines,
  });
}

class TopProduct {
  final String name;
  final double unitsSold;
  final double revenue;
  final double discountGiven;
  final double cogs;

  const TopProduct({
    required this.name,
    required this.unitsSold,
    required this.revenue,
    required this.discountGiven,
    this.cogs = 0.0,
  });

  double get profit => revenue - cogs;

  double get marginPercent => revenue == 0 ? 0.0 : (profit / revenue) * 100;
}

class InventoryValuationSummary {
  final double stockValue;
  final double retailValue;
  final num totalUnits;
  final int productCount;
  final int excludedCount;

  const InventoryValuationSummary({
    required this.stockValue,
    required this.retailValue,
    required this.totalUnits,
    required this.productCount,
    required this.excludedCount,
  });

  double get lockedProfit => retailValue - stockValue;

  static const empty = InventoryValuationSummary(
    stockValue: 0,
    retailValue: 0,
    totalUnits: 0,
    productCount: 0,
    excludedCount: 0,
  );
}

class InventoryValuationRow {
  final String productId;
  final String name;
  final num stock;
  final double purchasePrice;
  final double price;
  final String unit;

  const InventoryValuationRow({
    required this.productId,
    required this.name,
    required this.stock,
    required this.purchasePrice,
    required this.price,
    required this.unit,
  });

  double get stockValue => stock * purchasePrice;

  double get retailValue => stock * price;
}

class QuotationStats {
  final int quotationsIssued;
  final int invoicesInPeriod;
  final double conversionRate;

  const QuotationStats({
    required this.quotationsIssued,
    required this.invoicesInPeriod,
    required this.conversionRate,
  });

  static const QuotationStats empty = QuotationStats(
    quotationsIssued: 0,
    invoicesInPeriod: 0,
    conversionRate: 0,
  );
}

class InvoiceStatusRow {
  final String invoiceNumber;
  final String date;
  final String? dueDate;
  final String customerName;
  final double total;
  final double paid;
  final double outstanding;
  final int daysOverdue;
  final bool hasNoDueDate;
  final String status;
  final bool isOverdue;

  const InvoiceStatusRow({
    required this.invoiceNumber,
    required this.date,
    this.dueDate,
    required this.customerName,
    required this.total,
    required this.paid,
    required this.outstanding,
    required this.daysOverdue,
    required this.hasNoDueDate,
    required this.status,
    required this.isOverdue,
  });
}
