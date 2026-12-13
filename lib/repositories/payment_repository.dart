import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_payment.dart';
import 'package:invoiso/models/user.dart';

/// [requestId] (cloud): one id per Save the user means, kept when Save is
/// pressed again after a lost connection. The payments it saved get ids made
/// from it, so if the earlier try was saved, those are returned (batch: their
/// count) and nothing is added twice. Null = always a new payment.
abstract class PaymentRepository {
  Future<InvoicePayment> addPayment({
    required Invoice invoice,
    required double amountPaid,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
    String? requestId,
  });
  Future<int> addPaymentBatch({
    required List<Invoice> invoices,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
    String? requestId,
  });
  /// Applies a single payment across multiple invoices for the same
  /// customer (e.g. smallest outstanding balance first, so it clears as
  /// many whole invoices as possible). Writes one [InvoicePayment] per
  /// allocation with a positive amount, in a single transaction. Amounts
  /// must already be decided by the caller — this does no allocation itself.
  Future<List<InvoicePayment>> applyPaymentAcrossInvoices({
    required List<({Invoice invoice, double amount})> allocations,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
    String? requestId,
  });
  Future<List<InvoicePayment>> getPaymentsForInvoice(String invoiceId);
  Future<double> getTotalPaidForInvoice(String invoiceId);
  Future<Map<String, double>> getTotalPaidBatch(List<String> invoiceIds);
  /// Closes the remaining balance of [invoice] as bad debt (Write off).
  /// Cancel write-off = [deletePayment] on the returned row.
  Future<InvoicePayment> writeOff({
    required Invoice invoice,
    required DateTime date,
    String? reason,
    required User actingUser,
  });
  Future<void> deletePayment(String paymentId, {required User actingUser});
  Future<List<InvoicePayment>> getAllPaymentsBetween(DateTime from, DateTime to);
  Future<double> getTaxPaidBetween(DateTime from, DateTime to);
}
