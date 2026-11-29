import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_list_filter.dart';

/// Dashboard totals; [overdue] = the 10 oldest of the [overdueCount].
typedef DashboardFinancials = ({
  int count,
  double revenue,
  double outstanding,
  int overdueCount,
  List<Invoice> overdue,
});

abstract class InvoiceRepository {
  Future<void> insertInvoice(Invoice invoice);
  Future<void> updateInvoice(Invoice invoice);
  Future<double> getPreviousBalanceDueForInvoice(Invoice invoice);
  Future<double> getPreviousBalanceDueForCustomer({
    required String customerId,
    required String currencyCode,
    required DateTime asOfDate,
    String? currentInvoiceId,
  });
  Future<Invoice?> getInvoiceById(String id);
  Future<List<Invoice>> getAllInvoices();
  Future<List<Invoice>> getInvoicesForExport({
    DateTime? fromDate,
    DateTime? toDate,
    int? fromId,
    int? toId,
    String? filterType,
  });
  Future<int> countInvoicesForExport({
    DateTime? fromDate,
    DateTime? toDate,
    int? fromId,
    int? toId,
    String? filterType,
  });
  Future<List<Invoice>> getInvoicesPaginated({
    int page = 0,
    int pageSize = 50,
    String searchQuery = '',
    String? filterType,
    String orderBy = 'id',
    bool orderAscending = false,
    String? customerId,
    InvoiceListFilter filter = const InvoiceListFilter(),
  });
  Future<int> getInvoiceCount({
    String searchQuery = '',
    String? filterType,
    String? customerId,
    InvoiceListFilter filter = const InvoiceListFilter(),
  });
  Future<void> softDeleteInvoice(String id);
  Future<void> restoreInvoice(String id);
  /// Sets the lifecycle [status] ('draft'|'sent'|'accepted'|'declined'|
  /// 'converted') on a quotation.
  Future<void> setInvoiceStatus(String id, String status);
  /// Voids invoice [id], returning its stock. One-way — no undo.
  Future<void> declineInvoice(String id, {bool restock = true});
  /// Delivery note Open → Delivered. No stock change.
  Future<void> markDeliveryNoteDelivered(String id);
  /// Delivery note Open / Delivered → Cancelled. One-way, no stock change.
  Future<void> cancelDeliveryNote(String id);
  Future<void> permanentDeleteInvoice(String id);
  Future<List<Invoice>> getDeletedInvoices();
  Future<void> deleteInvoice(String id);
  Future<int> getTotalInvoiceCountIncludingTrashed();
  Future<String> generateNextId();
  Future<String> generateNextInvoiceNumber(String type);
  /// Non-consuming preview of [generateNextId] — for UI display only, must
  /// not advance any counter. Call [generateNextId] again at actual save time.
  Future<String> peekNextId();
  /// Non-consuming preview of [generateNextInvoiceNumber] — for UI display
  /// only, must not advance any counter. Call [generateNextInvoiceNumber]
  /// again at actual save time.
  Future<String> peekNextInvoiceNumber(String type);
  /// Dashboard money is strictly per-currency (M10 rule): revenue and
  /// outstanding sum only invoices in [currencyCode]; count is all invoices.
  Future<DashboardFinancials> getDashboardFinancials({required String currencyCode});
  /// Active delivery note per invoice id (not cancelled, not trashed).
  Future<Map<String, Invoice>> getActiveDeliveryNotes(List<String> invoiceIds);
  Future<List<Invoice>> getRecentInvoices(
      {int limit = 5, bool includeDeliveryNotes = false});
  Future<List<Invoice>> getDueSoonInvoices();
  /// This customer's not-fully-paid invoices, oldest first, across all
  /// currencies — for applying one payment across several open invoices.
  Future<List<Invoice>> getOpenInvoicesForCustomer(String customerId);
  /// Distinct (customer_id, customer_name) pairs that have at least one
  /// non-deleted invoice of [filterType] (or any type, if null) — for a
  /// customer picker scoped to the invoice list. Includes customers typed
  /// directly on an invoice without being saved to the Customers list — the
  /// invoice still snapshots a customer_id + customer_name for those, they
  /// just won't match a real Customer record.
  Future<List<({String id, String name})>> getCustomersWithInvoices({String? filterType});
  Future<List<Map<String, dynamic>>> getMonthlyRevenue({required String currencyCode});
  Future<List<Map<String, dynamic>>> getTopCustomers({required String currencyCode});
  Future<List<Map<String, dynamic>>> getTopProducts({required String currencyCode});
}
