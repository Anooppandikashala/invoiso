import 'package:invoiso/models/customer_credit.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/refund.dart';

/// Return management — credit / debit notes, refunds, customer credit.
abstract class ReturnRepository {
  /// [replaceDraft]: finalizing a saved draft note with the same id.
  Future<void> createCreditNote({
    required Invoice creditNote,
    Invoice? originalInvoice,
    RefundInput? immediateRefund,
    bool replaceDraft = false,
  });

  Future<void> createDebitNote({
    required Invoice debitNote,
    Invoice? originalInvoice,
    bool replaceDraft = false,
  });

  /// [requestId] (cloud): kept when Save is pressed again after a lost
  /// connection — it becomes the refund's id, so a refund the server already
  /// made is returned, not paid out twice. Null = a new refund.
  Future<Refund> recordRefund({
    required Invoice creditNote,
    required double amount,
    required DateTime date,
    String? method,
    String? notes,
    String? requestId,
  });

  Future<Refund> convertCreditToRefund({
    required Invoice creditNote,
    required double amount,
    required DateTime date,
    String? method,
    String? notes,
    String? requestId,
  });

  /// Applies a customer's stored credit against [invoice]; returns the amount
  /// actually consumed.
  /// [requestId]: as [recordRefund]; a repeat returns the amount applied.
  Future<double> applyCustomerCreditToInvoice({
    required Invoice invoice,
    required double amount,
    String? requestId,
  });

  Future<void> voidCreditNote(String creditNoteId);

  Future<List<Invoice>> getNotesForInvoice(String invoiceId);

  /// Credit / debit notes keyed by the invoice they were raised against.
  Future<Map<String, List<Invoice>>> getNotesForInvoices(
      List<String> invoiceIds);

  Future<Map<String, double>> getReturnedQtyByLine(String originalInvoiceId);
  /// Returned qty keyed `productId|batchId` (batch-wise stock prefill).
  Future<Map<String, double>> getReturnedQtyByBatch(String originalInvoiceId);

  Future<double> getRemainingCustomerCredit({
    required String customerId,
    String? customerName,
    required String currencyCode,
  });

  /// Open credit per source credit note, oldest first.
  Future<List<CustomerCreditSource>> getCustomerCreditSources({
    required String customerId,
    String? customerName,
    required String currencyCode,
  });

  Future<List<Refund>> getRefundsForCreditNote(String creditNoteId);

  /// 'Invoice' / 'Receipt' / … for [id], trashed rows included (a note keeps
  /// its label even if its document was trashed later).
  Future<String?> getDocumentType(String id);
}
