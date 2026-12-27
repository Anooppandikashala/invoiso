import 'dart:convert';
import 'package:invoiso/models/invoice_attachment.dart';
import 'package:invoiso/services/backend_services.dart';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/custom_invoice_layout.dart';
import 'package:invoiso/models/customer_field_settings.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/services/pdf/pdf_font_service.dart';
import 'package:invoiso/services/thermal_printer_service_v1.dart';
import 'pdf_settings.dart';
import 'pdf_widgets.dart';
import 'pdf_template_challan.dart';
import 'pdf_template_classic.dart';
import 'pdf_template_minimal.dart';
import 'pdf_template_modern.dart';
import 'pdf_template_executive.dart';
import 'pdf_template_compact.dart';
import 'pdf_template_thermal.dart';
import 'pdf_template_gridclassic.dart';
import 'package:invoiso_template_engine/invoiso_template_engine.dart';
import 'template_data_adapter.dart';
import 'pdf_attachments_page.dart';
import 'pdf_notes_page.dart';
import 'package:invoiso/utils/formatters.dart';
import 'package:invoiso/services/templates/active_template_pack.dart';

class PDFService {
  static Uint8List? _logoBytesCache;
  static String? _logoBase64Cache;
  static Uint8List? _watermarkBytesCache;
  static String? _watermarkBase64Cache;

  static Uint8List? _cachedLogoBytes(String? base64Logo) {
    if (base64Logo == null || base64Logo.isEmpty) {
      _logoBytesCache = null;
      _logoBase64Cache = null;
      return null;
    }
    if (base64Logo == _logoBase64Cache && _logoBytesCache != null) {
      return _logoBytesCache;
    }
    _logoBase64Cache = base64Logo;
    _logoBytesCache = base64Decode(base64Logo);
    return _logoBytesCache;
  }

  static void clearLogoCache() {
    _logoBytesCache = null;
    _logoBase64Cache = null;
  }

  static Uint8List? _cachedWatermarkBytes(String? base64Watermark) {
    if (base64Watermark == null || base64Watermark.isEmpty) {
      _watermarkBytesCache = null;
      _watermarkBase64Cache = null;
      return null;
    }
    if (base64Watermark == _watermarkBase64Cache && _watermarkBytesCache != null) {
      return _watermarkBytesCache;
    }
    _watermarkBase64Cache = base64Watermark;
    _watermarkBytesCache = base64Decode(base64Watermark);
    return _watermarkBytesCache;
  }

  static void clearWatermarkCache() {
    _watermarkBytesCache = null;
    _watermarkBase64Cache = null;
  }

  /// 'true' / 'false' → bool; never set → null (the caller's default applies).
  static bool? _boolSetting(String? v) => v == null ? null : v == 'true';

  /// Fetch all PDF generation settings in one parallel batch.
  /// Call once before a bulk export, then pass to [generateInvoicePDFWithSettings].
  static Future<PdfGenerationSettings> fetchPdfSettings({
    String datePattern = 'dd/MM/yyyy',
  }) async {
    await AmountFormat.load(); // Number format setting
    final results = await Future.wait<dynamic>([
      BackendServices.companyInfo.getCompanyInfo(), // 0
      BackendServices.settings.getInvoiceTemplate(), // 1
      BackendServices.settings.getSetting(SettingKey.invoicePrefix), // 2
      BackendServices.settings.getShowGstFields(), // 3
      BackendServices.settings.getShowQuantity(), // 4
      BackendServices.settings.getShowDiscount(), // 5
      BackendServices.settings.getShowTypeTag(), // 6
      BackendServices.settings.getBusinessType(), // 7
      BackendServices.settings.getUpiIds(), // 8
      BackendServices.settings.getSetting(SettingKey.showUpiQr), // 9
      BackendServices.settings.getShowBankDetails(), // 10
      BackendServices.settings.getBankAccounts(), // 11
      BackendServices.settings.getLogoPosition(), // 12
      BackendServices.settings.getLogoSize(), // 13
      BackendServices.settings.getCompanyLogo(), // 14
      BackendServices.settings.getSetting(SettingKey.thankYouNote), // 15
      BackendServices.settings.getShowInvoiceFooterBranding(), // 16
      BackendServices.settings.getPdfThemeColor(), // 17
      BackendServices.settings.getSignatureImage(), // 18
      BackendServices.settings.getSignaturePosition(), // 19
      BackendServices.settings.getShowPreviousBalance(), // 20
      BackendServices.settings.getPageSize(), // 21
      BackendServices.settings.getShowTotalQuantity(), // 22
      BackendServices.settings.getSetting(SettingKey.thermalItemLayout), // 23
      BackendServices.settings.getSetting(SettingKey.showAliasNameInPdf), // 24
      BackendServices.settings.getSignatureSize(), // 25
      BackendServices.settings.getWatermarkImage(), // 26
      BackendServices.settings.getWatermarkOpacity(), // 27
      BackendServices.settings.getSetting(SettingKey.showCgstSgst), // 28
      BackendServices.settings.getSetting(SettingKey.showRoundOff), // 29
      BackendServices.settings.getShowPhone(), // 30
      BackendServices.settings.getShowEmail(), // 31
      BackendServices.settings.getShowCompanyName(), // 32
      BackendServices.settings.getShowPan(), // 33
      BackendServices.settings.getShowFssai(), // 34
      BackendServices.settings.getShowWebsite(), // 35
      BackendServices.settings.getShowAddress(), // 36
      BackendServices.settings.getShowLogo(), // 37
      BackendServices.settings.getSetting(SettingKey.thermalCompanyNameSize), // 38
      BackendServices.settings.getSetting(SettingKey.invoiceLeadingZeros), // 39
      BackendServices.settings.getSetting(SettingKey.showDescriptionInPdf), // 40
      BackendServices.settings.getSetting(SettingKey.descriptionNewLineInPdf), // 41
      BackendServices.settings.getShowCustomerBusinessName(), // 42
      BackendServices.settings.getShowCustomerAddress(), // 43
      BackendServices.settings.getShowCustomerPhone(), // 44
      BackendServices.settings.getShowCustomerEmail(), // 45
      BackendServices.settings.getShowCustomerGstin(), // 46
      BackendServices.settings.getShowTimeInPdf(), // 47
      BackendServices.settings.getPdfTimeFormat(), // 48
      BackendServices.settings.getShowSlNoInPdf(), // 49
      BackendServices.settings.getPdfLandscape(), // 50
      BackendServices.settings.getWatermarkFullPage(), // 51
      BackendServices.settings.getInvoicePdfMetadataColumns(), // 52
      BackendServices.settings.getSetting(SettingKey.showTaxColumn), // 53
      BackendServices.settings.getSetting(SettingKey.pdfFontSize), // 54
      BackendServices.settings.getSetting(SettingKey.pdfCompanyNameFontSize), // 55
      BackendServices.settings.getSetting(SettingKey.pdfDocTitleFontSize), // 56
      BackendServices.settings.getSetting(SettingKey.pdfTableHeaderFontSize), // 57
      BackendServices.settings.getSetting(SettingKey.pdfTableItemsFontSize), // 58
      BackendServices.settings.getSetting(SettingKey.pdfTotalsFontSize), // 59
      CustomerFieldSettings.load(BackendServices.settings), // 60
      BackendServices.settings.getSetting(SettingKey.creditNotePrefix), // 61
      BackendServices.settings.getSetting(SettingKey.debitNotePrefix), // 62
      BackendServices.settings.getSetting(SettingKey.quotationPrefix), // 63
      BackendServices.settings.getSetting(SettingKey.receiptPrefix), // 64
      BackendServices.settings.getSetting(SettingKey.attachmentLayout), // 65
      BackendServices.settings.getSetting(SettingKey.paymentQrSource), // 66
      BackendServices.settings.getSetting(SettingKey.paymentQrEntries), // 67
      BackendServices.settings.getSetting(SettingKey.activeCustomLayout), // 68
      BackendServices.settings.getSetting(SettingKey.pdfRepeatTableHeader), // 69
      BackendServices.settings.getSetting(SettingKey.activeTemplatePack), // 70
      BackendServices.settings.getSetting(SettingKey.pdfMarginPreset), // 71
      BackendServices.settings.getSetting(SettingKey.pdfLetterheadTopMm), // 72
      BackendServices.settings.getSetting(SettingKey.showTaxIdInPdf), // 73
      BackendServices.settings.getSetting(SettingKey.showHsnColumn), // 74
      BackendServices.settings.getSetting(SettingKey.columnLabels), // 75
      BackendServices.settings.getSetting(SettingKey.deliveryNotePrefix), // 76
      BackendServices.settings.getSetting(SettingKey.deliveryNoteLayout), // 77
      BackendServices.settings.getSetting(SettingKey.showComputerGeneratedNote), // 78
      BackendServices.settings.getSetting(SettingKey.companyRegistrations), // 79
      BackendServices.settings.getSetting(SettingKey.templatePackPageSize), // 80
    ]);
    // Installed .invoiso template, decoded in memory only; replaces a custom layout.
    final pack = await loadActiveTemplatePack(results[70] as String?);

    final rawPrefix = (results[2] as String?) ?? 'INV';
    String dashed(String raw) {
      final p = raw.replaceFirst(RegExp(r'-+$'), '');
      return p.isNotEmpty ? '$p-' : '';
    }
    // Quotation/receipt prefix: empty or unset → null → invoice prefix.
    String? optionalDashed(String? raw) =>
        (raw == null || raw.trim().isEmpty) ? null : dashed(raw.trim());
    final pageSize = results[21] as PageSize;
    final template = effectiveInvoiceTemplateForPageSize(
      results[1] as InvoiceTemplate,
      pageSize,
    );
    final base64Logo = results[14] as String?;
    final themeColorHex = results[17] as String?;
    final base64Sig = results[18] as String?;
    final sigBytes = (base64Sig != null && base64Sig.isNotEmpty)
        ? base64Decode(base64Sig)
        : null;
    final pdfTheme = await PdfFontService.loadTheme();
    final fontSizeScale = pdfFontSizeFromKey(results[54] as String?).scale;
    final blockLayout = pack?.layoutFor(results[80] as String?) ?? _activeCustomLayoutFromJson(results[68] as String?)?.blockLayout;

    return PdfGenerationSettings(
      company: results[0] as CompanyInfo?,
      template: template,
      invoicePrefix: rawPrefix.isNotEmpty ? '$rawPrefix-' : '',
      creditNotePrefix: dashed((results[61] as String?) ?? 'CN'),
      debitNotePrefix: dashed((results[62] as String?) ?? 'DN'),
      deliveryNotePrefix: dashed((results[76] as String?) ?? 'DC'),
      quotationPrefix: optionalDashed(results[63] as String?),
      receiptPrefix: optionalDashed(results[64] as String?),
      showGst: results[3] as bool,
      showTaxIdSetting: _boolSetting(results[73] as String?),
      showHsnColumnSetting: _boolSetting(results[74] as String?),
      showQuantity: results[4] as bool,
      showDiscount: results[5] as bool,
      showTypeTag: results[6] as bool,
      businessType: results[7] as BusinessType,
      upiEntries: results[8] as List<UpiEntry>,
      showQrStr: results[9] as String?,
      showBankDetails: results[10] as bool,
      bankAccounts: results[11] as List<BankAccount>,
      logoPosition: results[12] as LogoPosition,
      logoSizePx: logoSizePx(results[13] as String),
      logoBytes: _cachedLogoBytes(base64Logo),
      thankYouNote: (results[15] as String?) ?? DefaultValues.thankYouNote,
      datePattern: datePattern,
      showFooterBranding: results[16] as bool,
      themeColor:
          themeColorHex == null ? null : PdfColor.fromHex(themeColorHex),
      signatureBytes: sigBytes,
      signaturePosition: results[19] as String,
      signatureSizePx: signatureSizePx(results[25] as String),
      showPreviousBalance: results[20] as bool,
      pageFormat: pageSizeToFormat(pageSize),
      pageSize: pageSize,
      showTotalQuantity: results[22] as bool,
      pdfTheme: pdfTheme,
      thermalItemLayout: (results[23] as String?) ?? 'table',
      showAliasName: (results[24] as String?) == 'true',
      watermarkBytes: _cachedWatermarkBytes(results[26] as String?),
      watermarkOpacity: results[27] as double,
      showCgstSgst: (results[28] as String?) == 'true',
      showTaxColumn: (results[53] as String?) != 'false',
      showRoundOff: (results[29] as String?) == 'true',
      showPhone: results[30] as bool,
      showEmail: results[31] as bool,
      showCompanyName: results[32] as bool,
      showPan: results[33] as bool,
      showFssai: results[34] as bool,
      companyRegistrations: [
        for (final r in CompanyRegistration.listFromJson(results[79] as String?))
          if (r.printable) r,
      ],
      showWebsite: results[35] as bool,
      showAddress: results[36] as bool,
      showLogo: results[37] as bool,
      thermalCompanyNameSize: (results[38] as String?) ?? 'medium',
      showLeadingZeros: (results[39] as String?) != 'false',
      showDescription: (results[40] as String?) == 'true',
      descriptionNewLine: (results[41] as String?) == 'true',
      showCustomerBusinessName: results[42] as bool,
      showCustomerAddress: results[43] as bool,
      showCustomerPhone: results[44] as bool,
      showCustomerEmail: results[45] as bool,
      showCustomerGstin: results[46] as bool,
      showTimeInPdf: results[47] as bool,
      pdfTimeFormat: results[48] as String,
      showSlNo: results[49] as bool,
      landscape: results[50] as bool,
      watermarkFullPage: results[51] as bool,
      metadataColumns: results[52] as Map<String, bool>,
      fontSizeScale: fontSizeScale,
      companyNameScale: pdfSectionScale(results[55] as String?, fontSizeScale),
      docTitleScale: pdfSectionScale(results[56] as String?, fontSizeScale),
      tableHeaderScale: pdfSectionScale(results[57] as String?, fontSizeScale),
      tableItemsScale: pdfSectionScale(results[58] as String?, fontSizeScale),
      totalsScale: pdfSectionScale(results[59] as String?, fontSizeScale),
      customerFields: results[60] as CustomerFieldSettings,
      attachmentsAsList: results[65] == 'list',
      deliveryNoteSimpleChallan:
          results[77] == 'challan' || results[77] == 'challan_no_prices',
      deliveryNoteHidePrices: results[77] == 'challan_no_prices',
      showComputerGeneratedNote: results[78] != 'false',
      paymentQrFromImage: results[66] == 'image',
      paymentQrEntries: PaymentQrEntry.listFromJson(results[67] as String?),
      blockLayout: blockLayout,
      pdfMonoTheme: blockLayout?['font'] == 'mono' ? await PdfFontService.loadMonoTheme() : null,
      overlayText: pack?.overlayText,
      repeatTableHeader: results[69] == 'true',
      pageMargins: PdfPageMargins.fromSettings(results[71] as String?, results[72] as String?),
      columnLabels: parseColumnLabels(results[75] as String?),
    );
  }

  /// Reads the persisted "currently active custom layout" JSON.
  /// Stored layouts must never break normal PDF generation, so malformed
  /// data is ignored here.
  static CustomInvoiceLayout? _activeCustomLayoutFromJson(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return CustomInvoiceLayout.fromMap(
        decoded.map((key, value) => MapEntry(key.toString(), value)),
      );
    } catch (_) {
      return null;
    }
  }

  /// Build a PDF document using pre-fetched settings — no DB reads.
  /// Use this in batch exports to avoid redundant settings fetches per invoice.
  static pw.Document generateInvoicePDFWithSettings(
      Invoice invoice, PdfGenerationSettings s,
      {double previousBalanceDue = 0.0}) {
    final notes = invoice.notes ?? '';
    if (notes.trim().isEmpty) {
      return _generateInvoicePDF(invoice, s, previousBalanceDue: previousBalanceDue);
    }
    try {
      return _generateInvoicePDF(invoice, s,
          previousBalanceDue: previousBalanceDue, layoutErrorsThrow: true);
    } catch (e) {
      debugPrint('Invoice PDF failed, retrying with notes on their own page: ${e.runtimeType}');
    }
    // The notes box can't continue on a next page: notes too tall for it are
    // printed on their own page(s) after the invoice (Issues.md #94).
    invoice.notes = 'See "Notes" at the end of this document';
    try {
      final pdf = _generateInvoicePDF(invoice, s, previousBalanceDue: previousBalanceDue);
      final pageFormat = pdf.document.pdfPageList.pages.first.pageFormat;
      pdf.addPage(buildNotesPage(notes, s,
          pageFormat: pageFormat, declined: invoice.status == 'declined'));
      return pdf;
    } finally {
      invoice.notes = notes;
    }
  }

  static pw.Document _generateInvoicePDF(
      Invoice invoice, PdfGenerationSettings s,
      {required double previousBalanceDue, bool layoutErrorsThrow = false}) {
    final pdf = pw.Document(theme: s.pdfTheme);
    final currencySymbol = invoice.currencySymbol;
    final effectivePreviousBalance =
        s.showPreviousBalance ? previousBalanceDue : 0.0;
    final pdfTheme = s.pdfTheme;
    final gstSplitOn = s.showCgstSgst &&
        isIndiaCountry(s.company?.country) &&
        invoice.taxMode != TaxMode.none;
    // Interstate supply → one IGST line; else the CGST/SGST 50/50 split.
    final showIgst = gstSplitOn && invoice.isInterState;
    final effectiveShowCgstSgst = gstSplitOn && !invoice.isInterState;

    String? effectiveUpiId = invoice.upiId;
    if (effectiveUpiId == null || effectiveUpiId.trim().isEmpty) {
      final fallback = s.upiEntries.where((e) => e.isDefault).firstOrNull ??
          s.upiEntries.firstOrNull;
      effectiveUpiId = fallback?.id;
    } else {
      effectiveUpiId = effectiveUpiId.trim();
    }
    // Uploaded QR mode: invoice's pick → default → first; no UPI QR.
    Uint8List? qrImageBytes;
    String? qrLabel;
    if (s.paymentQrFromImage) {
      final qr = s.paymentQrEntries
              .where((e) => e.id == invoice.paymentQrId)
              .firstOrNull ??
          s.paymentQrEntries.where((e) => e.isDefault).firstOrNull ??
          s.paymentQrEntries.firstOrNull;
      if (qr != null && qr.imageBase64.isNotEmpty) {
        qrImageBytes = base64Decode(qr.imageBase64);
        qrLabel = qr.label.trim().isNotEmpty ? qr.label.trim() : 'Scan to Pay';
      }
      effectiveUpiId = null;
    }
    final cgNote =
        s.showComputerGeneratedNote ? computerGeneratedNoteText(invoice) : '';
    // Delivery notes take no payment: no UPI / QR / bank details.
    final takesPayment = invoice.type != 'Delivery Note';
    if (!takesPayment) {
      effectiveUpiId = null;
      qrImageBytes = null;
    }
    final showUpiQr = s.showQrStr == 'true' &&
        invoice.status != 'declined' &&
        ((effectiveUpiId != null && effectiveUpiId.isNotEmpty) ||
            qrImageBytes != null) &&
        invoice.balanceDue > 0;

    BankAccount? effectiveBank;
    if (s.showBankDetails && takesPayment) {
      final savedId = invoice.bankAccountId;
      if (savedId != null && savedId.isNotEmpty) {
        effectiveBank =
            s.bankAccounts.where((e) => e.accountNumber == savedId).firstOrNull;
      }
      effectiveBank ??= s.bankAccounts.where((e) => e.isDefault).firstOrNull ??
          s.bankAccounts.firstOrNull;
    }

    // Landscape (PDF Settings → Orientation): turned page for the A4
    // templates. Grid Classic turns its own page; Compact / thermal can't.
    final turnedFormat = s.landscape &&
            s.template.supportsLandscape &&
            s.template != InvoiceTemplate.gridClassic
        ? s.pageFormat.landscape
        : s.pageFormat;

    // Simple challan for delivery notes: replaces the invoice template,
    // marketplace ones too. Thermal paper keeps the thermal template, which
    // hides prices itself in the no-price layout.
    if (invoice.type == 'Delivery Note' &&
        s.deliveryNoteSimpleChallan &&
        s.template != InvoiceTemplate.thermal) {
      pdf.addPage(buildChallanTemplate(
        invoice,
        s.company,
        s.prefixFor(invoice.type),
        showValues: !s.deliveryNoteHidePrices,
        currencySymbol: currencySymbol,
        showCgstSgst: effectiveShowCgstSgst,
        showIgst: showIgst,
        showTaxColumn: s.showTaxColumn,
        showRoundOff: s.showRoundOff,
        showGst: s.showGst,
        showTaxId: s.showTaxId,
        showHsn: s.showHsnColumn,
        hsnLabel: s.columnLabels['hsn'] ??
            (isIndiaCountry(s.company?.country) ? 'HSN/SAC' : 'HS Code'),
        showSlNo: s.showSlNo,
        showAliasName: s.showAliasName,
        showDescription: s.showDescription,
        datePattern: s.datePattern,
        showTimeInPdf: s.showTimeInPdf,
        pdfTimeFormat: s.pdfTimeFormat,
        logoBytes: s.logoBytes,
        showLogo: s.showLogo,
        logoSizePx: s.logoSizePx,
        signatureBytes: s.signatureBytes,
        signatureSizePx: s.signatureSizePx,
        showFooterBranding: s.showFooterBranding,
        computerGeneratedNote: cgNote,
        themeColor: s.themeColor,
        pageFormat: s.landscape && s.template.supportsLandscape
            ? s.pageFormat.landscape
            : s.pageFormat,
        columnLabels: s.columnLabels,
        fontSizeScale: s.fontSizeScale,
        attachmentsAsList: s.attachmentsAsList,
        pdfTheme: pdfTheme,
        pageMargins: s.pageMargins,
        showLeadingZeros: s.showLeadingZeros,
        showPhone: s.showPhone,
        showEmail: s.showEmail,
        showWebsite: s.showWebsite,
        showAddress: s.showAddress,
        showCompanyName: s.showCompanyName,
        showPan: s.showPan,
        showFssai: s.showFssai,
        companyRegistrations: s.companyRegistrations,
        showCustomerBusinessName: s.showCustomerBusinessName,
        showCustomerAddress: s.showCustomerAddress,
        showCustomerPhone: s.showCustomerPhone,
        showCustomerEmail: s.showCustomerEmail,
        showCustomerGstin: s.showCustomerGstin,
        customerFields: s.customerFields,
      ));
      return pdf;
    }

    // Imported block layouts replace the built-in templates entirely.
    // Landscape turns any store / custom layout (the engine reads
    // page.orientation; the layout's own paper size is kept).
    final layoutPage = s.blockLayout?['page'] ?? s.blockLayout?['paper'];
    final blockLayout = s.landscape && s.blockLayout != null
        ? {
            ...s.blockLayout!,
            'page': {if (layoutPage is Map) ...layoutPage, 'orientation': 'landscape'},
          }
        : s.blockLayout;
    final blocks = blockLayout?['layout'];
    // A template's A5 layout: logo, signature and footer as in the built-in A5 (Grid Classic).
    final a5Variant = blockLayout?['variant'] == PageSize.a5.key;
    if (blockLayout != null && blocks is List && blocks.isNotEmpty) {
      // A broken imported layout must never stop invoices from printing: build
      // it in its own document and fall back to the built-in template below.
      try {
        final blockPdf = pw.Document(
            theme: blockLayout['font'] == 'mono' ? s.pdfMonoTheme ?? s.pdfTheme : s.pdfTheme);
        blockPdf.addPage(buildBlockLayoutPage(
          document: blockLayout,
          data: buildTemplateData(
            invoice,
            s,
            bankAccount: effectiveBank,
            upiId: effectiveUpiId,
            showUpiQr: showUpiQr,
            qrLabel: qrLabel,
            previousBalanceDue: effectivePreviousBalance,
            showCgstSgst: effectiveShowCgstSgst,
            showIgst: showIgst,
          ),
          options: TemplateOptions(
            currencySymbol: currencySymbol,
            amountSeparator: AmountFormat.style.name,
            datePattern: s.datePattern,
            timeFormat: s.pdfTimeFormat,
            showTime: s.showTimeInPdf,
            showGst: s.showTaxId,
            showAliasName: s.showAliasName,
            showDescription: s.showDescription,
            signaturePosition: s.signaturePosition,
            signatureSizePx: a5Variant ? s.signatureSizePx * 0.7 : s.signatureSizePx,
            showFooterBranding: s.showFooterBranding,
            footerFontSize: a5Variant ? 6.2 : PdfLayout.footerBrandingFontSize,
            thankYouNote: s.thankYouNote,
            themeColor: s.themeColor,
            fontScale: s.fontSizeScale,
            companyNameScale: s.companyNameScale,
            docTitleScale: s.docTitleScale,
            tableHeaderScale: s.tableHeaderScale,
            tableItemsScale: s.tableItemsScale,
            totalsScale: s.totalsScale,
            logoSize: a5Variant ? s.logoSizePx * 0.68 : s.logoSizePx,
            watermarkOpacity: s.watermarkOpacity,
            watermarkFullPage: s.watermarkFullPage,
            // Margins setting: preset (all sides) or the layout's own, + letterhead space.
            pageMarginOverride: s.pageMargins.presetPoints,
            extraTopMargin: s.pageMargins.letterheadTopPoints,
            repeatTableHeader: s.repeatTableHeader,
            overlayText: s.overlayText,
          ),
          assets: TemplateAssets(
              logo: s.showLogo ? s.logoBytes : null,
              signature: s.signatureBytes,
              // Uploaded payment QR only when the built-ins would print it
              // (setting on, balance due, not declined).
              paymentQr: showUpiQr ? qrImageBytes : null,
              watermark: s.watermarkBytes),
          fallbackPageFormat: s.pageFormat,
        ));
        // Customer photos, as in the built-in templates, on the layout's paper.
        final layoutFormat = templatePageFormat(blockLayout, s.pageFormat);
        final photos = buildAttachmentsSection(invoice,
            pageFormat: layoutFormat,
            asList: s.attachmentsAsList,
            fontSizeScale: s.fontSizeScale);
        if (photos.isNotEmpty) {
          blockPdf.addPage(pw.MultiPage(
            pageTheme: pw.PageTheme(
                pageFormat: layoutFormat,
                theme: pdfTheme,
                margin: pw.EdgeInsets.all(PdfLayout.defaultHMargin)),
            build: (_) => photos,
          ));
        }
        return blockPdf;
      } catch (e, st) {
        if (layoutErrorsThrow) rethrow;
        // Type + stack only: the message could quote a template's layout (§9.5b).
        debugPrint('Custom layout failed, using built-in template: ${e.runtimeType}\n$st');
      }
    }

    // HSN/SAC column (HS Code outside India): own setting, and only when a line has a code.
    final showHsnColumn = s.showHsnColumn &&
        invoice.items.any((i) => i.product.hsncode.trim().isNotEmpty);
    final hsnLabel = s.columnLabels['hsn'] ??
        (isIndiaCountry(s.company?.country) ? 'HSN/SAC' : 'HS Code');

    switch (s.template) {
      case InvoiceTemplate.classic:
        pdf.addPage(buildClassicTemplate(
          invoice,
          s.company,
          currencySymbol,
          s.prefixFor(invoice.type),
          showCustomerBusinessName: s.showCustomerBusinessName,
          showCustomerAddress: s.showCustomerAddress,
          showCustomerPhone: s.showCustomerPhone,
          showCustomerEmail: s.showCustomerEmail,
          showCustomerGstin: s.showCustomerGstin,
          customerFields: s.customerFields,
          showTimeInPdf: s.showTimeInPdf,
          pdfTimeFormat: s.pdfTimeFormat,
          upiId: effectiveUpiId,
          qrImageBytes: qrImageBytes,
          qrLabel: qrLabel,
          showUpiQr: showUpiQr,
          showGst: s.showGst,
          showTaxId: s.showTaxId,
          showHsn: showHsnColumn,
          hsnLabel: hsnLabel,
          showSlNo: s.showSlNo,
          showQuantity: s.showQuantity,
          showDiscount: s.showDiscount,
          showTypeTag: s.showTypeTag,
          showAliasName: s.showAliasName,
          showDescription: s.showDescription,
          descriptionNewLine: s.descriptionNewLine,
          businessType: s.businessType,
          bankAccount: effectiveBank,
          datePattern: s.datePattern,
          logoPosition: s.logoPosition,
          logoSizePx: s.logoSizePx,
          logoBytes: s.logoBytes,
          thankYouNote: s.thankYouNote,
          showFooterBranding: s.showFooterBranding,
          computerGeneratedNote: cgNote,
          themeColor: s.themeColor,
          signatureBytes: s.signatureBytes,
          signaturePosition: s.signaturePosition,
          signatureSizePx: s.signatureSizePx,
          previousBalanceDue: effectivePreviousBalance,
          pageFormat: turnedFormat,
          metadataColumns: s.metadataColumns,
          columnLabels: s.columnLabels,
          fontSizeScale: s.fontSizeScale,
          attachmentsAsList: s.attachmentsAsList,
          companyNameScale: s.companyNameScale,
          docTitleScale: s.docTitleScale,
          tableHeaderScale: s.tableHeaderScale,
          tableItemsScale: s.tableItemsScale,
          totalsScale: s.totalsScale,
          pdfTheme: pdfTheme,
          watermarkBytes: s.watermarkBytes,
          watermarkOpacity: s.watermarkOpacity,
          watermarkFullPage: s.watermarkFullPage,
          pageMargins: s.pageMargins,
          showCgstSgst: effectiveShowCgstSgst,
          showIgst: showIgst,
          showTaxColumn: s.showTaxColumn,
          showRoundOff: s.showRoundOff,
          showLeadingZeros: s.showLeadingZeros,
          showPhone: s.showPhone,
          showEmail: s.showEmail,
          showCompanyName: s.showCompanyName,
          showPan: s.showPan,
          showFssai: s.showFssai,
          companyRegistrations: s.companyRegistrations,
          showWebsite: s.showWebsite,
          showAddress: s.showAddress,
          showLogo: s.showLogo,
        ));
      case InvoiceTemplate.modern:
        pdf.addPage(buildModernTemplate(
          invoice,
          s.company,
          currencySymbol,
          s.prefixFor(invoice.type),
          showCustomerBusinessName: s.showCustomerBusinessName,
          showCustomerAddress: s.showCustomerAddress,
          showCustomerPhone: s.showCustomerPhone,
          showCustomerEmail: s.showCustomerEmail,
          showCustomerGstin: s.showCustomerGstin,
          customerFields: s.customerFields,
          showTimeInPdf: s.showTimeInPdf,
          pdfTimeFormat: s.pdfTimeFormat,
          upiId: effectiveUpiId,
          qrImageBytes: qrImageBytes,
          qrLabel: qrLabel,
          showUpiQr: showUpiQr,
          showGst: s.showGst,
          showTaxId: s.showTaxId,
          showHsn: showHsnColumn,
          hsnLabel: hsnLabel,
          showSlNo: s.showSlNo,
          showQuantity: s.showQuantity,
          showDiscount: s.showDiscount,
          showTypeTag: s.showTypeTag,
          showAliasName: s.showAliasName,
          showDescription: s.showDescription,
          descriptionNewLine: s.descriptionNewLine,
          businessType: s.businessType,
          bankAccount: effectiveBank,
          datePattern: s.datePattern,
          logoPosition: s.logoPosition,
          logoSizePx: s.logoSizePx,
          logoBytes: s.logoBytes,
          thankYouNote: s.thankYouNote,
          showFooterBranding: s.showFooterBranding,
          computerGeneratedNote: cgNote,
          themeColor: s.themeColor,
          signatureBytes: s.signatureBytes,
          signaturePosition: s.signaturePosition,
          signatureSizePx: s.signatureSizePx,
          previousBalanceDue: effectivePreviousBalance,
          pageFormat: turnedFormat,
          metadataColumns: s.metadataColumns,
          columnLabels: s.columnLabels,
          fontSizeScale: s.fontSizeScale,
          attachmentsAsList: s.attachmentsAsList,
          companyNameScale: s.companyNameScale,
          docTitleScale: s.docTitleScale,
          tableHeaderScale: s.tableHeaderScale,
          tableItemsScale: s.tableItemsScale,
          totalsScale: s.totalsScale,
          pdfTheme: pdfTheme,
          watermarkBytes: s.watermarkBytes,
          watermarkOpacity: s.watermarkOpacity,
          watermarkFullPage: s.watermarkFullPage,
          pageMargins: s.pageMargins,
          showCgstSgst: effectiveShowCgstSgst,
          showIgst: showIgst,
          showTaxColumn: s.showTaxColumn,
          showRoundOff: s.showRoundOff,
          showLeadingZeros: s.showLeadingZeros,
          showPhone: s.showPhone,
          showEmail: s.showEmail,
          showCompanyName: s.showCompanyName,
          showPan: s.showPan,
          showFssai: s.showFssai,
          companyRegistrations: s.companyRegistrations,
          showWebsite: s.showWebsite,
          showAddress: s.showAddress,
          showLogo: s.showLogo,
        ));
      case InvoiceTemplate.minimal:
        pdf.addPage(buildMinimalTemplate(
          invoice,
          s.company,
          currencySymbol,
          s.prefixFor(invoice.type),
          showCustomerBusinessName: s.showCustomerBusinessName,
          showCustomerAddress: s.showCustomerAddress,
          showCustomerPhone: s.showCustomerPhone,
          showCustomerEmail: s.showCustomerEmail,
          showCustomerGstin: s.showCustomerGstin,
          customerFields: s.customerFields,
          showTimeInPdf: s.showTimeInPdf,
          pdfTimeFormat: s.pdfTimeFormat,
          upiId: effectiveUpiId,
          qrImageBytes: qrImageBytes,
          qrLabel: qrLabel,
          showUpiQr: showUpiQr,
          showGst: s.showGst,
          showTaxId: s.showTaxId,
          showHsn: showHsnColumn,
          hsnLabel: hsnLabel,
          showSlNo: s.showSlNo,
          showQuantity: s.showQuantity,
          showDiscount: s.showDiscount,
          showTypeTag: s.showTypeTag,
          showAliasName: s.showAliasName,
          showDescription: s.showDescription,
          descriptionNewLine: s.descriptionNewLine,
          businessType: s.businessType,
          bankAccount: effectiveBank,
          datePattern: s.datePattern,
          logoPosition: s.logoPosition,
          logoSizePx: s.logoSizePx,
          logoBytes: s.logoBytes,
          thankYouNote: s.thankYouNote,
          showFooterBranding: s.showFooterBranding,
          computerGeneratedNote: cgNote,
          themeColor: s.themeColor,
          signatureBytes: s.signatureBytes,
          signaturePosition: s.signaturePosition,
          signatureSizePx: s.signatureSizePx,
          previousBalanceDue: effectivePreviousBalance,
          pageFormat: turnedFormat,
          metadataColumns: s.metadataColumns,
          columnLabels: s.columnLabels,
          fontSizeScale: s.fontSizeScale,
          attachmentsAsList: s.attachmentsAsList,
          companyNameScale: s.companyNameScale,
          docTitleScale: s.docTitleScale,
          tableHeaderScale: s.tableHeaderScale,
          tableItemsScale: s.tableItemsScale,
          totalsScale: s.totalsScale,
          pdfTheme: pdfTheme,
          watermarkBytes: s.watermarkBytes,
          watermarkOpacity: s.watermarkOpacity,
          watermarkFullPage: s.watermarkFullPage,
          pageMargins: s.pageMargins,
          showCgstSgst: effectiveShowCgstSgst,
          showIgst: showIgst,
          showTaxColumn: s.showTaxColumn,
          showRoundOff: s.showRoundOff,
          showLeadingZeros: s.showLeadingZeros,
          showPhone: s.showPhone,
          showEmail: s.showEmail,
          showCompanyName: s.showCompanyName,
          showPan: s.showPan,
          showFssai: s.showFssai,
          companyRegistrations: s.companyRegistrations,
          showWebsite: s.showWebsite,
          showAddress: s.showAddress,
          showLogo: s.showLogo,
        ));
      case InvoiceTemplate.executive:
        pdf.addPage(buildExecutiveTemplate(
          invoice,
          s.company,
          currencySymbol,
          s.prefixFor(invoice.type),
          showCustomerBusinessName: s.showCustomerBusinessName,
          showCustomerAddress: s.showCustomerAddress,
          showCustomerPhone: s.showCustomerPhone,
          showCustomerEmail: s.showCustomerEmail,
          showCustomerGstin: s.showCustomerGstin,
          customerFields: s.customerFields,
          showTimeInPdf: s.showTimeInPdf,
          pdfTimeFormat: s.pdfTimeFormat,
          upiId: effectiveUpiId,
          qrImageBytes: qrImageBytes,
          qrLabel: qrLabel,
          showUpiQr: showUpiQr,
          showGst: s.showGst,
          showTaxId: s.showTaxId,
          showHsn: showHsnColumn,
          hsnLabel: hsnLabel,
          showSlNo: s.showSlNo,
          showQuantity: s.showQuantity,
          showDiscount: s.showDiscount,
          showTypeTag: s.showTypeTag,
          showAliasName: s.showAliasName,
          showDescription: s.showDescription,
          descriptionNewLine: s.descriptionNewLine,
          businessType: s.businessType,
          bankAccount: effectiveBank,
          datePattern: s.datePattern,
          logoPosition: s.logoPosition,
          logoSizePx: s.logoSizePx,
          logoBytes: s.logoBytes,
          thankYouNote: s.thankYouNote,
          showFooterBranding: s.showFooterBranding,
          computerGeneratedNote: cgNote,
          themeColor: s.themeColor,
          signatureBytes: s.signatureBytes,
          signaturePosition: s.signaturePosition,
          signatureSizePx: s.signatureSizePx,
          previousBalanceDue: effectivePreviousBalance,
          pageFormat: turnedFormat,
          metadataColumns: s.metadataColumns,
          columnLabels: s.columnLabels,
          fontSizeScale: s.fontSizeScale,
          attachmentsAsList: s.attachmentsAsList,
          companyNameScale: s.companyNameScale,
          docTitleScale: s.docTitleScale,
          tableHeaderScale: s.tableHeaderScale,
          tableItemsScale: s.tableItemsScale,
          totalsScale: s.totalsScale,
          pdfTheme: pdfTheme,
          watermarkBytes: s.watermarkBytes,
          watermarkOpacity: s.watermarkOpacity,
          watermarkFullPage: s.watermarkFullPage,
          pageMargins: s.pageMargins,
          showCgstSgst: effectiveShowCgstSgst,
          showIgst: showIgst,
          showTaxColumn: s.showTaxColumn,
          showRoundOff: s.showRoundOff,
          showLeadingZeros: s.showLeadingZeros,
          showPhone: s.showPhone,
          showEmail: s.showEmail,
          showCompanyName: s.showCompanyName,
          showPan: s.showPan,
          showFssai: s.showFssai,
          companyRegistrations: s.companyRegistrations,
          showWebsite: s.showWebsite,
          showAddress: s.showAddress,
          showLogo: s.showLogo,
        ));
      case InvoiceTemplate.compact:
        pdf.addPage(buildCompactTemplate(
          invoice,
          s.company,
          currencySymbol,
          s.prefixFor(invoice.type),
          showCustomerBusinessName: s.showCustomerBusinessName,
          showCustomerAddress: s.showCustomerAddress,
          showCustomerGstin: s.showCustomerGstin,
          customerFields: s.customerFields,
          showTimeInPdf: s.showTimeInPdf,
          pdfTimeFormat: s.pdfTimeFormat,
          upiId: effectiveUpiId,
          qrImageBytes: qrImageBytes,
          qrLabel: qrLabel,
          showUpiQr: showUpiQr,
          showGst: s.showGst,
          showTaxId: s.showTaxId,
          showHsn: showHsnColumn,
          hsnLabel: hsnLabel,
          showSlNo: s.showSlNo,
          showQuantity: s.showQuantity,
          showDiscount: s.showDiscount,
          showTypeTag: s.showTypeTag,
          showAliasName: s.showAliasName,
          showDescription: s.showDescription,
          descriptionNewLine: s.descriptionNewLine,
          businessType: s.businessType,
          bankAccount: effectiveBank,
          datePattern: s.datePattern,
          logoPosition: s.logoPosition,
          logoSizePx: s.logoSizePx,
          logoBytes: s.logoBytes,
          thankYouNote: s.thankYouNote,
          showFooterBranding: s.showFooterBranding,
          computerGeneratedNote: cgNote,
          themeColor: s.themeColor,
          signatureBytes: s.signatureBytes,
          signaturePosition: s.signaturePosition,
          signatureSizePx: s.signatureSizePx,
          previousBalanceDue: effectivePreviousBalance,
          showTotalQuantity: s.showTotalQuantity,
          pageFormat: s.pageFormat,
          metadataColumns: s.metadataColumns,
          columnLabels: s.columnLabels,
          fontSizeScale: s.fontSizeScale,
          attachmentsAsList: s.attachmentsAsList,
          companyNameScale: s.companyNameScale,
          docTitleScale: s.docTitleScale,
          tableHeaderScale: s.tableHeaderScale,
          tableItemsScale: s.tableItemsScale,
          totalsScale: s.totalsScale,
          pdfTheme: pdfTheme,
          watermarkBytes: s.watermarkBytes,
          watermarkOpacity: s.watermarkOpacity,
          watermarkFullPage: s.watermarkFullPage,
          pageMargins: s.pageMargins,
          showCgstSgst: effectiveShowCgstSgst,
          showIgst: showIgst,
          showTaxColumn: s.showTaxColumn,
          showRoundOff: s.showRoundOff,
          showLeadingZeros: s.showLeadingZeros,
          showPhone: s.showPhone,
          showCompanyName: s.showCompanyName,
          showPan: s.showPan,
          showFssai: s.showFssai,
          companyRegistrations: s.companyRegistrations,
          showAddress: s.showAddress,
          showLogo: s.showLogo,
        ));
      case InvoiceTemplate.thermal:
        pdf.addPage(buildThermalTemplate(
          invoice,
          s.company,
          currencySymbol,
          s.prefixFor(invoice.type),
          showCustomerBusinessName: s.showCustomerBusinessName,
          showCustomerPhone: s.showCustomerPhone,
          showCustomerGstin: s.showCustomerGstin,
          customerFields: s.customerFields,
          showTimeInPdf: s.showTimeInPdf,
          pdfTimeFormat: s.pdfTimeFormat,
          showGst: s.showGst,
          showTaxId: s.showTaxId,
          showHsn: s.showHsnColumn,
          hsnLabel: s.columnLabels['hsn'] ??
              (isIndiaCountry(s.company?.country) ? 'HSN' : 'HS Code'),
          columnLabels: s.columnLabels,
          showQuantity: s.showQuantity,
          showDiscount: s.showDiscount,
          showAliasName: s.showAliasName,
          showDescription: s.showDescription,
          datePattern: s.datePattern,
          thankYouNote: s.thankYouNote,
          showFooterBranding: s.showFooterBranding,
          computerGeneratedNote: cgNote,
          themeColor: s.themeColor,
          previousBalanceDue: effectivePreviousBalance,
          pageFormat: s.pageFormat,
          pageSize:s.pageSize,
          pdfTheme: pdfTheme,
          itemLayout: s.thermalItemLayout,
          companyNameSize: s.thermalCompanyNameSize,
          showTotalQuantity: s.showTotalQuantity,
          showSlNo: s.showSlNo,
          showTaxColumn: s.showTaxColumn,
          showCgstSgst: s.showCgstSgst,
          showCustomerAddress: s.showCustomerAddress,
          showCustomerEmail: s.showCustomerEmail,
          showPan: s.showPan,
          showFssai: s.showFssai,
          companyRegistrations: s.companyRegistrations,
          showRoundOff: s.showRoundOff,
          showLeadingZeros: s.showLeadingZeros,
          showPhone: s.showPhone,
          showEmail: s.showEmail,
          showWebsite: s.showWebsite,
          showCompanyName: s.showCompanyName,
          showAddress: s.showAddress,
          hidePrices:
              invoice.type == 'Delivery Note' && s.deliveryNoteHidePrices,
        ));
      case InvoiceTemplate.gridClassic:
        pw.MultiPage gridPage({required bool brandingInFrame}) =>
            buildGridClassicTemplate(
          invoice,
          s.company,
          currencySymbol,
          s.prefixFor(invoice.type),
          showCustomerBusinessName: s.showCustomerBusinessName,
          showCustomerAddress: s.showCustomerAddress,
          showCustomerPhone: s.showCustomerPhone,
          showCustomerEmail: s.showCustomerEmail,
          showCustomerGstin: s.showCustomerGstin,
          customerFields: s.customerFields,
          showTimeInPdf: s.showTimeInPdf,
          pdfTimeFormat: s.pdfTimeFormat,
          upiId: effectiveUpiId,
          qrImageBytes: qrImageBytes,
          qrLabel: qrLabel,
          showUpiQr: showUpiQr,
          showGst: s.showGst,
          showTaxId: s.showTaxId,
          showHsn: showHsnColumn,
          hsnLabel: hsnLabel,
          showSlNo: s.showSlNo,
          showQuantity: s.showQuantity,
          showDiscount: s.showDiscount,
          showTypeTag: s.showTypeTag,
          showAliasName: s.showAliasName,
          showDescription: s.showDescription,
          descriptionNewLine: s.descriptionNewLine,
          showTotalQuantity: s.showTotalQuantity,
          businessType: s.businessType,
          bankAccount: effectiveBank,
          datePattern: s.datePattern,
          logoBytes: s.logoBytes,
          logoSizePx: s.logoSizePx,
          thankYouNote: s.thankYouNote,
          showFooterBranding: s.showFooterBranding,
          computerGeneratedNote: cgNote,
          themeColor: s.themeColor,
          signatureBytes: s.signatureBytes,
          signaturePosition: s.signaturePosition,
          signatureSizePx: s.signatureSizePx,
          previousBalanceDue: effectivePreviousBalance,
          pageFormat: s.pageFormat,
          landscape: s.landscape,
          metadataColumns: s.metadataColumns,
          columnLabels: s.columnLabels,
          fontSizeScale: s.fontSizeScale,
          attachmentsAsList: s.attachmentsAsList,
          companyNameScale: s.companyNameScale,
          docTitleScale: s.docTitleScale,
          tableHeaderScale: s.tableHeaderScale,
          tableItemsScale: s.tableItemsScale,
          totalsScale: s.totalsScale,
          pdfTheme: pdfTheme,
          logoPosition: s.logoPosition,
          watermarkBytes: s.watermarkBytes,
          watermarkOpacity: s.watermarkOpacity,
          watermarkFullPage: s.watermarkFullPage,
          pageMargins: s.pageMargins,
          showCgstSgst: effectiveShowCgstSgst,
          showIgst: showIgst,
          showTaxColumn: s.showTaxColumn,
          showRoundOff: s.showRoundOff,
          showLeadingZeros: s.showLeadingZeros,
          showPhone: s.showPhone,
          showCompanyName: s.showCompanyName,
          showPan: s.showPan,
          showFssai: s.showFssai,
          companyRegistrations: s.companyRegistrations,
          showAddress: s.showAddress,
          showLogo: s.showLogo,
          brandingInFrame: brandingInFrame,
        );
        // Single page: branding inside the frame (can't be cropped off).
        // Multi-page: re-render with branding in the page footer only, so the
        // in-frame branding line can never push a near-empty extra page.
        pdf.addPage(gridPage(brandingInFrame: true));
        if (s.showFooterBranding && pdf.document.pdfPageList.pages.length > 1) {
          final multiPagePdf = pw.Document(theme: s.pdfTheme);
          multiPagePdf.addPage(gridPage(brandingInFrame: false));
          return multiPagePdf;
        }
    }
    return pdf;
  }

  /// Loads [invoice]'s customer photos (public attachments, in order) for its
  /// PDF. Missing files are skipped. Call next to [attachReturnInfo].
  static Future<void> attachPdfAttachments(Invoice invoice) async {
    final photos = <PdfAttachmentImage>[];
    for (final a in await BackendServices.attachments.listFor(invoice.id)) {
      if (!a.isPublic) continue;
      final bytes = await BackendServices.attachments.readBytes(a);
      if (bytes != null) photos.add((bytes: bytes, caption: a.caption));
    }
    invoice.pdfAttachments = photos;
  }

  /// Credit notes print their refunds in the notes block — load them onto
  /// [invoice] before rendering. No-op for other document types.
  static Future<void> attachReturnInfo(Invoice invoice) async {
    if (invoice.type != 'Credit Note' && invoice.type != 'Debit Note') return;
    if (invoice.originalInvoiceId != null) {
      invoice.originalInvoiceType =
          await BackendServices.returns.getDocumentType(invoice.originalInvoiceId!);
    }
    if (invoice.type != 'Credit Note') return;
    invoice.refunds = await BackendServices.returns.getRefundsForCreditNote(invoice.id);
  }

  static Future<pw.Document> generateInvoicePDF(Invoice invoice,
      {String datePattern = 'dd/MM/yyyy'}) async {
    final settings = await fetchPdfSettings(datePattern: datePattern);
    await attachReturnInfo(invoice);
    await attachPdfAttachments(invoice);
    final previousBalanceDue = settings.showPreviousBalance
        ? await BackendServices.invoices.getPreviousBalanceDueForInvoice(invoice)
        : 0.0;
    return generateInvoicePDFWithSettings(
      invoice,
      settings,
      previousBalanceDue: previousBalanceDue,
    );
  }

  static PdfPageFormat pageSizeToFormat(PageSize size) {
    switch (size) {
      case PageSize.a5:
        return PdfPageFormat.a5;
      case PageSize.a6:
        return PdfPageFormat.a6;
      case PageSize.thermal80:
        return PdfPageFormat.roll80;
      case PageSize.thermal58:
        return PdfPageFormat(58 * PdfPageFormat.mm, double.infinity);
      case PageSize.a4:
        return PdfPageFormat.a4;
    }
  }

  static Future<void> _downloadWithPicker(
          BuildContext context, Uint8List pdfBytes, Invoice invoice) =>
      savePdfWithPicker(context, pdfBytes, buildPdfFilename(invoice));

  /// Save-as picker for any PDF bytes, then opens the saved file.
  static Future<void> savePdfWithPicker(
      BuildContext context, Uint8List pdfBytes, String filename) async {
    final savePath = await FilePicker.platform.saveFile(
      dialogTitle: 'Save Invoice PDF',
      fileName: filename,
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      bytes: Platform.isAndroid ? pdfBytes : null,
    );
    if (savePath == null) return;
    var finalPath = savePath;
    if (!Platform.isAndroid) {
      // file_picker's native save dialog doesn't reliably keep the .pdf
      // extension on desktop (observed writing "Invoice.file") — enforce it
      // before we write the bytes ourselves. Android writes via `bytes`
      // above straight to the URI the picker returned, so it can't be
      // renamed after the fact.
      if (!finalPath.toLowerCase().endsWith('.pdf')) finalPath += '.pdf';
      await File(finalPath).writeAsBytes(pdfBytes);
    }
    await OpenFile.open(finalPath);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Saved: $finalPath'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  static Future<void> downloadPDF(BuildContext context, Invoice invoice) async {
    try {
      final dateFmt = await BackendServices.settings.getDateFormat();
      final pdf = await generateInvoicePDF(invoice, datePattern: dateFmt.key);
      final bytes = await pdf.save();
      if (context.mounted) {
        await _downloadWithPicker(context, bytes, invoice);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error downloading PDF: $e')),
        );
      }
    }
  }

  static String buildPdfFilename(Invoice invoice) {
    final rawNumber =
        (invoice.invoiceNumber ?? invoice.id).replaceAll(RegExp(r'^0+'), '');
    final invoiceNumber = rawNumber.isEmpty ? '0' : rawNumber;
    final fullName = invoice.customer.name
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'\s+'), '_')
        .replaceAll(RegExp(r'[^a-z0-9_]'), '');
    final date = DateFormat('yyyyMMdd', 'en_US').format(invoice.date);
    return 'inv-$invoiceNumber-$fullName-$date.pdf';
  }

  static Future<void> showCenteredPDFViewer(
      BuildContext context, Uint8List pdfBytes, Invoice invoice, PdfPageFormat paper) async {
    return showDialog(
      context: context,
      builder: (dialogContext) => Dialog(
        insetPadding: const EdgeInsets.all(16),
        child: SizedBox(
          width: (MediaQuery.sizeOf(dialogContext).width * 0.8)
              .clamp(300.0, AppLayout.maxWidthNarrow),
          height: (MediaQuery.sizeOf(dialogContext).height * 0.9)
              .clamp(400.0, 1000.0),
          child: Column(
            children: [
              AppBar(
                automaticallyImplyLeading: false,
                title: Text(invoice.pdfNumberText('') != null
                    ? '${invoice.invoiceTitle ?? invoice.type} #${invoice.pdfNumberText('')}'
                    : invoice.invoiceTitle ?? invoice.type),
                actions: [
                  // Drafts: preview only — Print / Download after Finalize.
                  if (!invoice.isDraft) ...[
                  IconButton(
                    icon: const Icon(Icons.print_outlined),
                    tooltip: 'Print',
                    onPressed: () async {
                      final template = await BackendServices.settings.getInvoiceTemplate();
                      if (template == InvoiceTemplate.thermal) {
                        if (!dialogContext.mounted) return;
                        await ThermalPrinterService.printInvoice(
                            dialogContext, invoice);
                      } else {
                        await Printing.layoutPdf(
                            format: paper, onLayout: (_) async => pdfBytes);
                      }
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.download_outlined),
                    tooltip: 'Download',
                    onPressed: () =>
                        _downloadWithPicker(context, pdfBytes, invoice),
                  ),
                  ],
                  IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: 'Close',
                    onPressed: () => Navigator.pop(dialogContext),
                  ),
                ],
              ),
              Expanded(
                child: SfPdfViewer.memory(
                  pdfBytes,
                  pageLayoutMode: PdfPageLayoutMode.continuous,
                  canShowPageLoadingIndicator: false,
                  canShowScrollStatus: false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
