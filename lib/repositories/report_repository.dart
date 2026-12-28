import 'package:invoiso/models/report_models.dart';

abstract class ReportRepository {
  Future<RevenueKpi> getRevenueSummary(DateTime from, DateTime to, {required String currencyCode});
  Future<List<MonthlyPoint>> getMonthlyRevenueTrend(DateTime from, DateTime to, {required String currencyCode});
  Future<List<DailyPoint>> getDailyRevenueTrend(DateTime from, DateTime to, {required String currencyCode});
  Future<StatusBreakdown> getPaymentStatusBreakdown(DateTime from, DateTime to, {required String currencyCode});
  Future<List<AgedReceivable>> getAgedReceivables({required String currencyCode});
  Future<List<AgedReceivableSummaryRow>> getAgedReceivableSummary({required String currencyCode});
  /// Payments received + refunds paid out in the period, by their own dates.
  Future<Collections> getCollections(DateTime from, DateTime to, {required String currencyCode});
  Future<List<WriteOffRow>> getWriteOffs(DateTime from, DateTime to, {required String currencyCode});
  /// Total outstanding (all-time, not date-bound) per customer, keyed by
  /// customer_id — for a customer-list "Outstanding" column/filter/sort.
  Future<Map<String, double>> getOutstandingByCustomer({required String currencyCode});
  /// Distinct currency codes actually used across (non-deleted) invoices —
  /// for a currency picker, e.g. next to the Outstanding column.
  Future<List<String>> getInvoiceCurrencies();
  Future<List<TaxBucket>> getTaxByRate(DateTime from, DateTime to, {required String currencyCode});
  /// GST HSN summary (GSTR-1 Table 12).
  Future<List<HsnSummaryRow>> getHsnSummary(DateTime from, DateTime to, {required String currencyCode});
  /// GST documents issued (GSTR-1 Table 13).
  Future<List<DocumentIssuedRow>> getDocumentsIssued(DateTime from, DateTime to);
  Future<List<TopCustomer>> getTopCustomers(DateTime from, DateTime to, {int limit = 500, required String currencyCode});
  Future<List<CustomerStatementCustomer>> getStatementCustomers({required String currencyCode});
  Future<List<CustomerStatement>> getCustomerStatements(String customerKey, DateTime from, DateTime to, {required String currencyCode});
  Future<List<TopProduct>> getTopProducts(DateTime from, DateTime to, {int limit = 500, required String currencyCode, bool rankByProfit = false});
  Future<QuotationStats> getQuotationStats(DateTime from, DateTime to, {required String currencyCode});
  Future<List<InvoiceStatusRow>> getInvoiceStatusList(DateTime from, DateTime to, {required String currencyCode});
  Future<int> getMissingCostItemCount(DateTime from, DateTime to, {required String currencyCode});
  Future<InventoryValuationSummary> getInventoryValuationSummary();
  Future<List<InventoryValuationRow>> getInventoryValuationRows({int? limit = 500});
}
