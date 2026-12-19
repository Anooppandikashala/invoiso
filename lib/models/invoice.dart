import 'package:invoiso/common/common.dart';
import 'package:invoiso/domain/invoice_calculator.dart';
import 'package:invoiso/domain/invoice_totals_calculator.dart';
import 'additional_cost.dart';
import 'custom_field_value.dart';
import 'customer.dart';
import 'invoice_item.dart';
import 'invoice_payment.dart';
import 'refund.dart';
import 'invoice_attachment.dart';

class Invoice {
  String id;
  String? invoiceNumber; // per-type sequential display number; null on legacy rows (falls back to id)
  Customer customer;
  List<InvoiceItem> items;
  DateTime date;
  String? notes;
  String? privateNotes; // in-app only — never on PDF / thermal / receipts
  double taxRate;
  String type;
  String? invoiceTitle; // GST document title override (e.g. "Tax Invoice", "Bill of Supply"); null = use type
  String currencyCode;
  String currencySymbol;
  TaxMode taxMode;
  bool isInterState; // India: interstate supply → show IGST instead of CGST/SGST
  String? placeOfSupply; // India GST: 2-digit state code; null = not recorded (pre-v61)
  bool reverseCharge; // India GST: tax payable by the recipient (Rule 46(p))
  List<InvoicePayment> payments;
  String? upiId; // selected UPI account for this invoice
  String? paymentQrId; // selected uploaded payment QR (PaymentQrEntry.id); null = company default
  String? bankAccountId; // selected bank account label key for this invoice
  DateTime? dueDate;
  String?
      quantityLabel; // custom label for the Qty column (e.g. "Words", "Hours")
  List<AdditionalCost>
      additionalCosts; // e.g. Shipping, Packaging (untaxed unless marked taxable)
  double previousBalance;
  InvoiceDiscountType invoiceDiscountType; // invoice-level discount, applied to the taxable value before tax
  double invoiceDiscountValue;
  bool hideInvoiceNumber; // hide real invoice number in PDF output only
  String? customInvoiceNumber; // shown instead of invoiceNumber in PDF when hideInvoiceNumber is true
  List<CustomFieldValue> customFields; // user-defined per-invoice fields (e.g. Vehicle No, Delivery Note)
  String? status; // quotation lifecycle: 'draft'|'sent'|'accepted'|'declined'|'converted'; null == 'draft'.
  // For type=='Invoice': only 'declined' is used (invoice voided, stock returned); null == active.
  String? convertedToInvoiceId; // on a quotation → id of the invoice it was converted into
  String? convertedFromInvoiceId; // on an invoice → id of the source quotation it was converted from

  // Return management — set only when type is 'Credit Note' or 'Debit Note'.
  String? originalInvoiceId; // linked invoice; null for a standalone note
  String? originalInvoiceNumber; // snapshot of the linked invoice's number
  DateTime? originalInvoiceDate; // snapshot of the linked invoice's date
  String? returnReason; // e.g. "Damaged", "Wrong item", "Price revision"
  CreditSettlement? creditSettlement; // credit note only; how its value is settled
  // Credit note only, PDF-only: refunds paid against it, loaded just before
  // rendering (PDFService.attachReturnInfo). Not stored on the invoices row.
  List<Refund> refunds = const [];
  // Credit / debit note, display-only: type of the linked document ('Invoice'
  // or 'Receipt'), loaded with [refunds] so labels say "Against Receipt".
  String? originalInvoiceType;
  // PDF-only: customer photos (public attachments, file order), loaded just
  // before rendering (PDFService.attachPdfAttachments). Not stored on the row.
  List<PdfAttachmentImage> pdfAttachments = const [];
  bool isDraft; // saved as a draft — no invoiceNumber yet, excluded from revenue/tax/stock

  Invoice({
    required this.id,
    this.invoiceNumber,
    required this.customer,
    required this.items,
    required this.date,
    required this.type,
    this.invoiceTitle,
    this.notes,
    this.privateNotes,
    this.taxRate = 0.0,
    this.currencyCode = 'INR',
    this.currencySymbol = '₹',
    this.taxMode = TaxMode.global,
    this.isInterState = false,
    this.placeOfSupply,
    this.reverseCharge = false,
    this.payments = const [],
    this.upiId,
    this.paymentQrId,
    this.bankAccountId,
    this.dueDate,
    this.quantityLabel,
    this.additionalCosts = const [],
    this.previousBalance = 0.0,
    this.invoiceDiscountType = InvoiceDiscountType.percent,
    this.invoiceDiscountValue = 0.0,
    this.hideInvoiceNumber = false,
    this.customInvoiceNumber,
    this.customFields = const [],
    this.originalInvoiceId,
    this.originalInvoiceNumber,
    this.originalInvoiceDate,
    this.returnReason,
    this.creditSettlement,
    this.status,
    this.convertedToInvoiceId,
    this.convertedFromInvoiceId,
    this.isDraft = false,
  });

  bool get isConverted => status == 'converted';
  bool get isDelivered => status == 'delivered';

  /// Short number label for thermal receipts, by document type.
  String get thermalNumberLabel {
    switch (type) {
      case 'Quotation':
        return 'Quote No';
      case 'Receipt':
        return 'Receipt No';
      case 'Credit Note':
        return 'CN No';
      case 'Debit Note':
        return 'DN No';
      case 'Delivery Note':
        return 'DC No';
      default:
        return 'Inv No';
    }
  }

  /// Text to render for the invoice number in PDF/receipt output, or null to omit the line entirely.
  String? pdfNumberText(String invoicePrefix, {bool showLeadingZeros = true}) {
    if (isDraft) return 'DRAFT'; // no real number assigned yet
    if (hideInvoiceNumber) {
      final c = customInvoiceNumber?.trim();
      return (c != null && c.isNotEmpty) ? c : null;
    }
    final number = invoiceNumber ?? id;
    if (showLeadingZeros) return '$invoicePrefix$number';
    final stripped = number.replaceFirst(RegExp(r'^0+'), '');
    return '$invoicePrefix${stripped.isEmpty ? '0' : stripped}';
  }

  InvoiceTotals get _totals => InvoiceTotalsCalculator.totals(
        lines: items.map((item) => item._amountsForInvoice(
            taxMode: taxMode, globalTaxRatePercent: taxRate * 100)),
        taxMode: taxMode,
        globalTaxRate: taxRate,
        globalTaxRateFormat: TaxRateFormat.fraction,
        additionalCosts: additionalCosts,
        invoiceDiscountType: invoiceDiscountType,
        invoiceDiscountValue: invoiceDiscountValue,
      );

  /// Per-line taxable base / tax in this invoice's tax mode (same as totals),
  /// net of the invoice-level discount — so GSTR-1, the PDFs and [total] all
  /// reconcile from the same numbers.
  List<InvoiceLineAmount> get lineAmounts {
    final lines = [
      for (final item in items)
        item._amountsForInvoice(
            taxMode: taxMode, globalTaxRatePercent: taxRate * 100),
    ];
    return InvoiceTotalsCalculator.applyInvoiceDiscount(
      lines: lines,
      invoiceDiscountType: invoiceDiscountType,
      invoiceDiscountValue: invoiceDiscountValue,
    ).lines;
  }

  double get subtotal => _totals.subtotal;

  double get grossSubtotal => _totals.grossSubtotal;

  double get totalDiscount => _totals.totalDiscount;

  double get taxableDiscount => _totals.taxableDiscount;

  double get tax => _totals.tax;

  /// Taxable value of taxed charges; taxable value = subtotal + this.
  double get taxableChargesTotal => _totals.taxableChargesTotal;

  /// Taxed charge → its taxable value (printed before the tax rows);
  /// null → untaxed (printed after the tax rows at its amount).
  double? chargeTaxableValue(AdditionalCost c) =>
      InvoiceTotalsCalculator.chargeTaxableValue(c, taxMode, taxRate);

  double get additionalCostsTotal =>
      additionalCosts.fold(0.0, (sum, c) => sum + c.amount);

  double get invoiceDiscountAmount => _totals.invoiceDiscountAmount;

  double get total => _totals.total;

  /// Money received — write-offs ([writtenOff]) left out.
  double get amountPaid => payments.fold(
      0.0, (sum, p) => p.isWriteOff ? sum : sum + p.amountPaid);

  /// Balance closed as bad debt (Write off).
  double get writtenOff => payments.fold(
      0.0, (sum, p) => p.isWriteOff ? sum + p.amountPaid : sum);

  bool get isWrittenOff => writtenOff > InvoiceCalculator.moneyEpsilon;

  double get outstandingBalance => InvoiceCalculator.outstanding(
      total: total, paid: amountPaid + writtenOff);

  PaymentStatus get paymentStatus => InvoiceCalculator.paymentStatus(
      total: total, paid: amountPaid + writtenOff);

  /// Balance printed on documents (PDF, thermal, UPI QR): total less money
  /// received. Ignores write-offs — an internal entry; the customer still
  /// owes it. Equals [outstandingBalance] when nothing is written off.
  double get balanceDue =>
      InvoiceCalculator.outstanding(total: total, paid: amountPaid);
}

extension _InvoiceItemTotals on InvoiceItem {
  InvoiceLineAmount _amountsForInvoice({
    required TaxMode taxMode,
    required double globalTaxRatePercent,
  }) =>
      InvoiceTotalsCalculator.line(
        price: effectivePrice,
        quantity: quantity,
        discount: discount,
        discountPerUnit: discountPerUnit,
        discountIsPercent: discountIsPercent,
        extraCost: extraCost ?? 0.0,
        taxRatePercent: product.tax_rate.toDouble(),
        priceIncludesTax: product.priceIncludesTax,
        taxMode: taxMode,
        globalTaxRatePercent: globalTaxRatePercent,
      );
}
