import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:invoiso/common/common.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/customer_field_settings.dart';

/// Item-table headers the user can rename (Settings → Column Labels). Qty has
/// its own setting (SettingKey.quantityLabel); CGST/SGST/IGST stay fixed.
const kColumnLabelKeys = ['slNo', 'item', 'hsn', 'price', 'tax', 'discount', 'total'];
const kColumnLabelMaxLength = 20;

/// SettingKey.columnLabels JSON → non-empty labels by key; bad data = none.
Map<String, String> parseColumnLabels(String? raw) {
  if (raw == null || raw.trim().isEmpty) return const {};
  try {
    final decoded = jsonDecode(raw);
    if (decoded is! Map) return const {};
    return {
      for (final e in decoded.entries)
        if (e.value is String && (e.value as String).trim().isNotEmpty)
          e.key.toString(): (e.value as String).trim(),
    };
  } catch (_) {
    return const {};
  }
}

/// All per-session settings needed to render a PDF.
/// Fetch once via [PDFService.fetchPdfSettings], reuse for every invoice in a batch.
class PdfGenerationSettings {
  final CompanyInfo? company;
  final InvoiceTemplate template;
  final String invoicePrefix;
  final String creditNotePrefix;
  final String debitNotePrefix;
  final String deliveryNotePrefix;
  final String? quotationPrefix; // null = use invoicePrefix
  final String? receiptPrefix; // null = use invoicePrefix
  final bool showGst;
  // Company / customer tax ID (GSTIN, VAT No…) and the HSN/SAC column have
  // their own settings; null (never set) = follow Enable GST like before.
  final bool? showTaxIdSetting;
  final bool? showHsnColumnSetting;
  bool get showTaxId => showTaxIdSetting ?? showGst;
  bool get showHsnColumn => showHsnColumnSetting ?? showGst;
  final bool showQuantity;
  final bool showDiscount;
  final bool showTypeTag;
  final bool showAliasName;
  final bool showDescription;
  final bool descriptionNewLine;
  final BusinessType businessType;
  final List<UpiEntry> upiEntries;
  final String? showQrStr;
  final bool paymentQrFromImage; // Company Info QR source = 'image'
  final List<PaymentQrEntry> paymentQrEntries;
  final bool showBankDetails;
  final bool showPhone;
  final bool showEmail;
  final bool showCompanyName;
  final bool showPan;
  final bool showFssai;
  /// Other registrations to print (CIN, D.L. No. ...), printable ones only.
  final List<CompanyRegistration> companyRegistrations;
  final bool showWebsite;
  final bool showAddress;
  final bool showLogo;
  final bool showCustomerBusinessName;
  final bool showCustomerAddress;
  final bool showCustomerPhone;
  final bool showCustomerEmail;
  final bool showCustomerGstin;
  final bool showTimeInPdf;
  final String pdfTimeFormat;
  final List<BankAccount> bankAccounts;
  final LogoPosition logoPosition;
  final double logoSizePx;
  final Uint8List? logoBytes;
  final String thankYouNote;
  final String datePattern;
  final bool showFooterBranding;
  final PdfColor? themeColor;
  final Uint8List? signatureBytes;
  final String signaturePosition;
  final double signatureSizePx;
  final bool showPreviousBalance;
  final PdfPageFormat pageFormat;
  final bool showTotalQuantity;
  final pw.ThemeData pdfTheme;
  /// [pdfTheme] with a monospace text font, for layouts with `"font": "mono"`.
  final pw.ThemeData? pdfMonoTheme;

  /// Custom item-table headers by [kColumnLabelKeys] key; missing = default.
  final Map<String, String> columnLabels;
  final PageSize pageSize;
  final String thermalItemLayout;
  final String thermalCompanyNameSize;
  final Uint8List? watermarkBytes;
  final double watermarkOpacity;
  final bool watermarkFullPage;
  final bool showCgstSgst;
  final bool showTaxColumn;
  final bool showRoundOff;
  final bool showLeadingZeros;
  final bool showSlNo;
  final bool landscape;
  // Which product-metadata columns print in the Grid Classic A4 items table.
  final Map<String, bool> metadataColumns;
  // Optional customer fields (Ship To, age/DOB/gender, custom fields).
  final CustomerFieldSettings customerFields;
  // Attachments page(s): one photo per row with its caption, else a grid.
  final bool attachmentsAsList;
  // Delivery notes print the simple challan instead of the invoice
  // template (DeliveryNotePlan.md Phase 7b) — with values, or without prices
  // when [deliveryNoteHidePrices] (thermal hides prices only then).
  final bool deliveryNoteSimpleChallan;
  final bool deliveryNoteHidePrices;
  // "This is a computer-generated <title>." at the end of every document
  // (ComputerGeneratedNotePlan.md); setting unset = on.
  final bool showComputerGeneratedNote;

  /// Items-table header on every page of a long table (custom templates).
  final bool repeatTableHeader;
  // Multiplier for every font in non-thermal templates (PdfFontSize.scale).
  final double fontSizeScale;
  /// Page margins setting (presets + letterhead space); thermal ignores it.
  final PdfPageMargins pageMargins;
  // Resolved per-section scales (section preset, else fontSizeScale).
  final double companyNameScale;
  final double docTitleScale;
  final double tableHeaderScale;
  final double tableItemsScale;
  final double totalsScale;
  /// Block-based custom layout document (`{ page, theme, layout }`) that
  /// replaces the built-in template when present.
  final Map<String, dynamic>? blockLayout;

  /// Licence watermark over every page of an installed template ("PREVIEW" /
  /// "LICENCE VERIFICATION PENDING"); null = none.
  final String? overlayText;

  const PdfGenerationSettings({
    required this.company,
    required this.template,
    required this.invoicePrefix,
    this.creditNotePrefix = 'CN-',
    this.debitNotePrefix = 'DN-',
    this.deliveryNotePrefix = 'DC-',
    this.quotationPrefix,
    this.receiptPrefix,
    required this.showGst,
    this.showTaxIdSetting,
    this.showHsnColumnSetting,
    required this.showQuantity,
    required this.showDiscount,
    required this.showTypeTag,
    required this.businessType,
    required this.upiEntries,
    required this.showQrStr,
    required this.showBankDetails,
    required this.bankAccounts,
    required this.logoPosition,
    required this.logoSizePx,
    required this.logoBytes,
    required this.thankYouNote,
    required this.datePattern,
    required this.showFooterBranding,
    required this.themeColor,
    required this.showPreviousBalance,
    required this.pageFormat,
    required this.pageSize,
    required this.showTotalQuantity,
    required this.pdfTheme,
    required this.showCgstSgst,
    this.showTaxColumn = true,
    this.thermalItemLayout = 'table',
    this.thermalCompanyNameSize = 'medium',
    this.signatureBytes,
    this.signaturePosition = 'left',
    this.signatureSizePx = 50,
    this.showAliasName = false,
    this.showDescription = false,
    this.descriptionNewLine = false,
    this.watermarkBytes,
    this.watermarkOpacity = 0.12,
    this.watermarkFullPage = false,
    this.showRoundOff = false,
    this.showPhone = true,
    this.showEmail = true,
    this.showCompanyName = true,
    this.showPan = true,
    this.showFssai = true,
    this.companyRegistrations = const [],
    this.showWebsite = true,
    this.showAddress = true,
    this.showLogo = true,
    this.showCustomerBusinessName = true,
    this.showCustomerAddress = true,
    this.showCustomerPhone = true,
    this.showCustomerEmail = true,
    this.showCustomerGstin = true,
    this.showTimeInPdf = true,
    this.pdfTimeFormat = '24',
    this.showLeadingZeros = true,
    this.showSlNo = true,
    this.landscape = false,
    this.metadataColumns = const {},
    this.customerFields = const CustomerFieldSettings(),
    this.attachmentsAsList = false,
    this.deliveryNoteSimpleChallan = false,
    this.deliveryNoteHidePrices = false,
    this.showComputerGeneratedNote = true,
    this.repeatTableHeader = false,
    this.paymentQrFromImage = false,
    this.paymentQrEntries = const [],
    this.fontSizeScale = 1.0,
    this.pageMargins = const PdfPageMargins(),
    this.companyNameScale = 1.0,
    this.docTitleScale = 1.0,
    this.tableHeaderScale = 1.0,
    this.tableItemsScale = 1.0,
    this.totalsScale = 1.0,
    this.blockLayout,
    this.overlayText,
    this.pdfMonoTheme,
    this.columnLabels = const {},
  });

  /// Number prefix for a document [type]; quotation/receipt fall back to the
  /// invoice prefix when not set.
  String prefixFor(String type) {
    switch (type) {
      case 'Credit Note':
        return creditNotePrefix;
      case 'Debit Note':
        return debitNotePrefix;
      case 'Delivery Note':
        return deliveryNotePrefix;
      case 'Quotation':
        return quotationPrefix ?? invoicePrefix;
      case 'Receipt':
        return receiptPrefix ?? invoicePrefix;
      default:
        return invoicePrefix;
    }
  }
}

/// Page-margin setting for invoice PDFs (not thermal): a preset for all four
/// sides — or each template's own margins — plus extra space at the top of
/// every page for pre-printed letterhead paper.
class PdfPageMargins {
  /// 'template' | 'narrow' | 'normal' | 'wide'.
  final String preset;
  final int letterheadTopMm;

  const PdfPageMargins({this.preset = 'template', this.letterheadTopMm = 0});

  static const presets = ['template', 'narrow', 'normal', 'wide'];
  static const maxLetterheadTopMm = 80;

  factory PdfPageMargins.fromSettings(String? preset, String? letterheadTopMm) =>
      PdfPageMargins(
        preset: presets.contains(preset) ? preset! : 'template',
        letterheadTopMm: (int.tryParse(letterheadTopMm ?? '') ?? 0).clamp(0, maxLetterheadTopMm),
      );

  /// All-sides margin in points for the preset, or null for the template's own.
  double? get presetPoints => switch (preset) {
        'narrow' => 5 * PdfPageFormat.mm,
        'normal' => 8 * PdfPageFormat.mm,
        'wide' => 15 * PdfPageFormat.mm,
        _ => null,
      };

  double get letterheadTopPoints => letterheadTopMm * PdfPageFormat.mm;

  /// [templateDefault] with this setting applied.
  pw.EdgeInsets apply(pw.EdgeInsets templateDefault) {
    final all = presetPoints;
    final base = all == null ? templateDefault : pw.EdgeInsets.all(all);
    return letterheadTopMm == 0 ? base : base.copyWith(top: base.top + letterheadTopPoints);
  }

  @override
  bool operator ==(Object other) =>
      other is PdfPageMargins && other.preset == preset && other.letterheadTopMm == letterheadTopMm;

  @override
  int get hashCode => Object.hash(preset, letterheadTopMm);
}
