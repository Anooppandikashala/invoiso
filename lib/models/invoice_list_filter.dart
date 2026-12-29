/// Invoice list filters applied in the query, before pagination
/// (Issues.md #39). Defaults = no filtering.
class InvoiceListFilter {
  final DateTime? dateFrom;
  final DateTime? dateTo;
  final int? numberFrom;
  final int? numberTo;

  /// 'all' | 'overdue' | 'due_today' | 'due_week' | 'due_month'
  final String dueDate;

  /// 'all' | 'paid' | 'partial' | 'unpaid' | 'declined' — applies to
  /// 'Invoice' rows only. 'declined' = only declined invoices.
  final String paymentStatus;

  /// Drop fully-paid Invoices (other types are kept).
  final bool hidePaid;

  /// Drop declined invoices. Ignored when [paymentStatus] is 'declined'.
  final bool hideDeclined;

  final bool hideDrafts;

  const InvoiceListFilter({
    this.dateFrom,
    this.dateTo,
    this.numberFrom,
    this.numberTo,
    this.dueDate = 'all',
    this.paymentStatus = 'all',
    this.hidePaid = false,
    this.hideDeclined = false,
    this.hideDrafts = false,
  });
}
