import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_payment.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/repositories/payment_repository.dart';

class SqlitePaymentRepository implements PaymentRepository {
  @override
  Future<InvoicePayment> writeOff({
    required Invoice invoice,
    required DateTime date,
    String? reason,
    required User actingUser,
  }) =>
      PaymentService.writeOff(
          invoice: invoice, date: date, reason: reason, actingUser: actingUser);
  @override
  Future<InvoicePayment> addPayment({
    required Invoice invoice,
    required double amountPaid,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
  }) =>
      PaymentService.addPayment(
        invoice: invoice,
        amountPaid: amountPaid,
        datePaid: datePaid,
        paymentMethod: paymentMethod,
        notes: notes,
      );
  @override
  Future<int> addPaymentBatch({
    required List<Invoice> invoices,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
  }) =>
      PaymentService.addPaymentBatch(
        invoices: invoices,
        datePaid: datePaid,
        paymentMethod: paymentMethod,
        notes: notes,
      );
  @override
  Future<List<InvoicePayment>> applyPaymentAcrossInvoices({
    required List<({Invoice invoice, double amount})> allocations,
    required DateTime datePaid,
    String? paymentMethod,
    String? notes,
  }) =>
      PaymentService.applyPaymentAcrossInvoices(
        allocations: allocations,
        datePaid: datePaid,
        paymentMethod: paymentMethod,
        notes: notes,
      );
  @override
  Future<List<InvoicePayment>> getPaymentsForInvoice(String invoiceId) =>
      PaymentService.getPaymentsForInvoice(invoiceId);
  @override
  Future<double> getTotalPaidForInvoice(String invoiceId) =>
      PaymentService.getTotalPaidForInvoice(invoiceId);
  @override
  Future<Map<String, double>> getTotalPaidBatch(List<String> invoiceIds) =>
      PaymentService.getTotalPaidBatch(invoiceIds);
  @override
  Future<void> deletePayment(String paymentId, {required User actingUser}) =>
      PaymentService.deletePayment(paymentId, actingUser: actingUser);
  @override
  Future<List<InvoicePayment>> getAllPaymentsBetween(DateTime from, DateTime to) =>
      PaymentService.getAllPaymentsBetween(from, to);
  @override
  Future<double> getTaxPaidBetween(DateTime from, DateTime to) =>
      PaymentService.getTaxPaidBetween(from, to);
}
