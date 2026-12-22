import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:invoiso/services/pdf/pdf_attachments_page.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/custom_field_value.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/customer_field_settings.dart';
import 'package:invoiso/services/pdf/pdf_settings.dart';
import 'pdf_widgets.dart';

pw.MultiPage buildClassicTemplate(
  Invoice invoice,
  CompanyInfo? company,
  String currencySymbol,
  String invoicePrefix, {
  String? upiId,
  bool showUpiQr = false,
  Uint8List? qrImageBytes, // uploaded payment QR (replaces the UPI QR)
  String? qrLabel,
  bool showGst = true,
  bool showTaxId = true, // company / customer tax ID (GSTIN, VAT No…)
  bool showHsn = true, // HSN/SAC column
  String hsnLabel = 'HSN/SAC',
  bool showSlNo = true,
  bool showQuantity = true,
  bool showDiscount = true,
  bool showTypeTag = true,
  bool showAliasName = false,
  bool showDescription = false,
  bool descriptionNewLine = false,
  BusinessType businessType = BusinessType.both,
  BankAccount? bankAccount,
  String datePattern = 'dd/MM/yyyy',
  LogoPosition logoPosition = LogoPosition.left,
  double logoSizePx = 90,
  Uint8List? logoBytes,
  String thankYouNote = '',
  bool showFooterBranding = true,
  // "This is a computer-generated <title>." line; empty = off.
  String computerGeneratedNote = '',
  PdfColor? themeColor,
  Uint8List? signatureBytes,
  String signaturePosition = 'left',
  double signatureSizePx = 50,
  double previousBalanceDue = 0.0,
  PdfPageFormat pageFormat = PdfPageFormat.a4,
  Map<String, bool> metadataColumns = const {},
  Map<String, String> columnLabels = const {},
  double fontSizeScale = 1.0,
  bool attachmentsAsList = false,
  // Per-section scales; each replaces fontSizeScale for its section.
  double companyNameScale = 1.0,
  double docTitleScale = 1.0,
  double tableHeaderScale = 1.0,
  double tableItemsScale = 1.0,
  double totalsScale = 1.0,
  pw.ThemeData? pdfTheme,
  Uint8List? watermarkBytes,
  double watermarkOpacity = 0.12,
  bool watermarkFullPage = false,
  PdfPageMargins pageMargins = const PdfPageMargins(),
  bool showCgstSgst = false,
  bool showIgst = false,
  bool showTaxColumn = true,
  bool showRoundOff = false,
  bool showLeadingZeros = true,
  bool showPhone = true,
  bool showEmail = true,
  bool showCompanyName = true,
  bool showPan = true,
  bool showFssai = true,
  List<CompanyRegistration> companyRegistrations = const [],
  bool showWebsite = true,
  bool showAddress = true,
  bool showLogo = true,
  bool showCustomerBusinessName = true,
  bool showCustomerAddress = true,
  bool showCustomerPhone = true,
  bool showCustomerEmail = true,
  bool showCustomerGstin = true,
  CustomerFieldSettings customerFields = const CustomerFieldSettings(),
  bool showTimeInPdf = true,
  String pdfTimeFormat = '24',
}) {
  // User's PDF text size scales every font; paddings/gaps unchanged.
  final style = classicPdfStyle.scaled(fontSizeScale);
  final accentColor = themeColor ?? PdfColors.indigo900;
  final logoImage = logoBytes != null ? pw.MemoryImage(logoBytes) : null;
  final signatureImage =
      signatureBytes != null ? pw.MemoryImage(signatureBytes) : null;
  final thankyouNote = thankYouNote;
  final title = (invoice.invoiceTitle?.trim().isNotEmpty ?? false)
      ? invoice.invoiceTitle!.toUpperCase()
      : invoice.type.toUpperCase();
  final gstin = company?.gstin ?? '';
  final gstLabel = taxLabel(company?.country);
  final panNumber = company?.panNumber ?? '';
  final fssaiCode = company?.fssaiCode ?? '';
  final companyIdParts = <String>[
    if (showTaxId && gstin.isNotEmpty) '$gstLabel: $gstin',
    if (showPan && panNumber.isNotEmpty) '${panLabel(company?.country)}: $panNumber',
    if (showFssai && fssaiCode.isNotEmpty && isIndiaCountry(company?.country))
      'FSSAI: $fssaiCode',
  ];
  // GSTIN + PAN + FSSAI all present → one joined line; fewer → line by line.
  final allCompanyIds = companyIdParts.length == 3;
  final companyIdLine = companyIdParts.join('   ');

  final fullPageWatermark = watermarkFullPage && watermarkBytes != null;
  return pw.MultiPage(
    pageTheme: pw.PageTheme(
      pageFormat: pageFormat,
      theme: pdfTheme,
      margin: pageMargins.apply(pw.EdgeInsets.all(PdfLayout.defaultHMargin)),
      buildBackground: fullPageWatermark
          ? (context) =>
              buildFullPageWatermark(watermarkBytes, watermarkOpacity)
          : null,
      buildForeground: invoice.status == 'declined'
          ? (context) => buildDeclinedStamp()
          : null,
    ),
    footer: (context) => pw.Container(
      alignment: pw.Alignment.centerRight,
      margin: const pw.EdgeInsets.only(top: 20),
      child: withComputerGeneratedNote(computerGeneratedNote, pw.Text(
        showFooterBranding
            ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
            : "Page ${context.pageNumber} of ${context.pagesCount}",
        style: pw.TextStyle(fontSize: PdfLayout.footerBrandingFontSize * fontSizeScale, color: PdfColors.grey600),
      )),
    ),
    build: (context) => [
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          if (showLogo && logoImage != null && logoPosition == LogoPosition.left)
            buildCompanyLogo(logoImage, size: logoSizePx),
          pw.Container(
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey100,
              borderRadius: pw.BorderRadius.circular(4),
              border: pw.Border.all(color: PdfColors.grey300, width: 0.5),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(showCompanyName ? (company?.name ?? '') : '',
                    style: pw.TextStyle(
                        fontSize: classicPdfStyle.titleFontSize * companyNameScale,
                        fontWeight: pw.FontWeight.bold,
                        color: accentColor)),
                pw.SizedBox(height: 4),
                if (showAddress)
                  pw.Text(company?.address ?? '',
                      style: pw.TextStyle(fontSize: style.subtitleFontSize)),
                if (showPhone)
                  pw.Text('Phone: ${company?.phone ?? ''}',
                      style: pw.TextStyle(fontSize: style.subtitleFontSize)),
                if (showEmail)
                  pw.Text('Email: ${company?.email ?? ''}',
                      style: pw.TextStyle(fontSize: style.subtitleFontSize)),
                if (showWebsite && (company?.website ?? '').isNotEmpty)
                  pw.Text('Web: ${company!.website}',
                      style: pw.TextStyle(fontSize: style.subtitleFontSize)),
              ],
            ),
          ),
          if (showLogo && logoImage != null && logoPosition == LogoPosition.right)
            buildCompanyLogo(logoImage, size: logoSizePx),
        ],
      ),

      pw.SizedBox(height: 6),
      if (allCompanyIds && companyIdLine.isNotEmpty)
        pw.Center(child: pw.Text(companyIdLine,
            style: pw.TextStyle(
                fontStyle: pw.FontStyle.normal,
                fontSize: style.subtitleFontSize,
                color: PdfColors.grey700)),)
      else
        for (final id in companyIdParts)
          pw.Center(child: pw.Text(id,
              style: pw.TextStyle(
                  fontSize: style.subtitleFontSize,
                  color: PdfColors.grey700))),
      if (companyRegistrations.isNotEmpty)
        pw.Center(
            child: companyRegistrationsWrap(
                companyRegistrations,
                pw.TextStyle(
                    fontSize: style.subtitleFontSize,
                    color: PdfColors.grey700),
                alignment: pw.WrapAlignment.center)),
      pw.Divider(thickness: 1, color: accentColor),
      //pw.SizedBox(height: classicPdfStyle.headerGap),
      pw.Center(child: pw.Text(title,
        style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: classicPdfStyle.typeFont * docTitleScale),),),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Container(
                padding: pw.EdgeInsets.symmetric(horizontal: style.sectionPadding, vertical: style.sectionPadding),
                color: PdfColors.grey200,
                child: pw.Text("BILL TO",
                    style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: style.labelFontSize,
                        color: PdfColors.grey700)),
              ),
              pw.Padding(
                padding: pw.EdgeInsets.symmetric(horizontal: style.sectionPadding, vertical: style.sectionPadding),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.SizedBox(height: style.headerGap),
                    pw.Text(invoice.customer.name,
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: style.bodyFontSize)),
                    if (showCustomerBusinessName && invoice.customer.businessName.isNotEmpty)
                      pw.Text(invoice.customer.businessName,
                          style: pw.TextStyle(fontSize: style.bodyFontSize)),
                    if (showCustomerAddress && invoice.customer.address.isNotEmpty)
                      pw.Text(invoice.customer.address,
                          style: pw.TextStyle(fontSize: style.bodyFontSize)),
                    if (showCustomerPhone && invoice.customer.phone.isNotEmpty)
                      pw.Text(invoice.customer.phone,
                          style: pw.TextStyle(fontSize: style.bodyFontSize)),
                    if (showCustomerEmail && invoice.customer.email.isNotEmpty)
                      pw.Text(invoice.customer.email,
                          style: pw.TextStyle(fontSize: style.bodyFontSize)),
                    if (showTaxId && showCustomerGstin && invoice.customer.gstin.isNotEmpty)
                      pw.Text(
                          "${taxLabel(company?.country)}: ${invoice.customer.gstin}",
                          style: pw.TextStyle(
                              fontStyle: pw.FontStyle.italic,
                              fontSize: style.subtitleFontSize,
                              color: PdfColors.grey600)),
                    for (final (label, value) in gstSupplyLines(invoice, showGst: showGst))
                      pw.Text('$label: $value',
                          style: pw.TextStyle(
                              fontStyle: pw.FontStyle.italic,
                              fontSize: style.subtitleFontSize,
                              color: PdfColors.grey600)),
                    for (final line in customerExtraLines(
                        invoice.customer, customerFields, invoice.date, datePattern))
                      pw.Text(line,
                          style: pw.TextStyle(fontSize: style.bodyFontSize)),
                  ],
                ),
              ),
            ],
          ),
          if (showShipTo(invoice.customer, customerFields))
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  padding: pw.EdgeInsets.symmetric(horizontal: style.sectionPadding, vertical: style.sectionPadding),
                  color: PdfColors.grey200,
                  child: pw.Text("SHIP TO",
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: style.labelFontSize,
                          color: PdfColors.grey700)),
                ),
                pw.Padding(
                  padding: pw.EdgeInsets.symmetric(horizontal: style.sectionPadding, vertical: style.sectionPadding),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.SizedBox(height: style.headerGap),
                      for (final line in shipToLines(invoice.customer))
                        pw.Text(line,
                            style: pw.TextStyle(fontSize: style.bodyFontSize)),
                    ],
                  ),
                ),
              ],
            ),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              if (invoice.pdfNumberText(invoicePrefix, showLeadingZeros: showLeadingZeros) != null)
                pw.Text(
                    "#: ${invoice.pdfNumberText(invoicePrefix, showLeadingZeros: showLeadingZeros)}",
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: style.subtitleFontSize)),
              pw.Text(
                  "Date: ${formatPdfDateTime(invoice.date, datePattern, showTime: showTimeInPdf, timeFormat: pdfTimeFormat)}",
                  style: pw.TextStyle(fontSize: style.bodyFontSize)),
              if (invoice.dueDate != null)
                pw.Text("Due Date: ${formatPdfDate(invoice.dueDate!, datePattern)}",
                    style: pw.TextStyle(fontSize: style.bodyFontSize)),
            ],
          ),
        ],
      ),
      if (invoice.customFields.any((f) => f.value.trim().isNotEmpty)) ...[
        pw.SizedBox(height: 5),
        () {
          final filled = invoice.customFields
              .where((f) => f.value.trim().isNotEmpty)
              .toList();
          pw.Widget fieldCell(CustomFieldValue? f) => pw.Padding(
                padding: pw.EdgeInsets.symmetric(
                    horizontal: style.sectionPadding, vertical: 3),
                child: f == null
                    ? null
                    : pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(f.label,
                              style: pw.TextStyle(
                                  fontSize: style.subtitleFontSize,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.grey700)),
                          pw.Text(f.value,
                              style: pw.TextStyle(fontSize: style.bodyFontSize)),
                        ],
                      ),
              );
          return pw.Container(
            decoration: pw.BoxDecoration(
              borderRadius: pw.BorderRadius.circular(4),
              border: pw.Border.all(color: PdfColors.grey300, width: 0.5),
            ),
            child: pw.Table(
              columnWidths: const {
                0: pw.FlexColumnWidth(1),
                1: pw.FlexColumnWidth(1),
                2: pw.FlexColumnWidth(1),
              },
              children: [
                for (var i = 0; i < filled.length; i += 3)
                  pw.TableRow(children: [
                    fieldCell(filled[i]),
                    fieldCell(i + 1 < filled.length ? filled[i + 1] : null),
                    fieldCell(i + 2 < filled.length ? filled[i + 2] : null),
                  ]),
              ],
            ),
          );
        }(),
      ],
      pw.SizedBox(height: 5),
      buildInvoiceTable(invoice,
          InvoiceTemplate.classic,
          pageFormat,
          headerColor: accentColor,
          textColor: PdfColors.white,
          showHsn: showHsn,
          hsnLabel: hsnLabel,
          showSlNo: showSlNo,
          showQuantity: showQuantity,
          showDiscount: showDiscount,
          showTypeTag: showTypeTag,
          showAliasName: showAliasName,
          showDescription: showDescription,
          descriptionNewLine: descriptionNewLine,
          businessType: businessType,
          watermarkBytes: fullPageWatermark ? null : watermarkBytes,
          watermarkOpacity: watermarkOpacity,
          showCgstSgst: showCgstSgst, showIgst: showIgst,
          showTaxColumn: showTaxColumn,
          tableFontSize: classicPdfStyle.tableFontSize * tableItemsScale,
          tableHeaderFontSize: classicPdfStyle.tableFontSize * tableHeaderScale,
          columnScale: tableItemsScale > tableHeaderScale ? tableItemsScale : tableHeaderScale,
          cellPaddingH: style.cellPaddingH,
          cellPaddingV: style.cellPaddingV,
          metadataColumns: metadataColumns,
          columnLabels: columnLabels,
          metadataDatePattern: datePattern),

      pw.SizedBox(height: 5),

      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Expanded(child: buildAdditionalNotes(invoice, fontSize: 10 * fontSizeScale, accentColor: accentColor)),
          pw.SizedBox(width: 20),
          buildEnhancedTotals(
            invoice,
            PdfColors.grey200,
            PdfColors.black,
            accentColor,
            currencySymbol,
            previousBalanceDue: previousBalanceDue,
            showCgstSgst: showCgstSgst, showIgst: showIgst,
            showRoundOff: showRoundOff,
            fontSize: classicPdfStyle.totalsFontSize * totalsScale,
          ),
        ],
      ),

      if (signatureImage != null || (showUpiQr && (upiId != null || qrImageBytes != null)) || bankAccount != null) ...[
        pw.SizedBox(height: 5),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: signaturePosition == 'right'
              ? [
                  buildBankUpiRow(
                    bankAccount: bankAccount,
                    showUpiQr: showUpiQr,
                    upiId: upiId,
                    qrImageBytes: qrImageBytes,
                    qrLabel: qrLabel,
                    companyName: company?.name ?? '',
                    amount: invoice.balanceDue,
                    currencyCode: invoice.currencyCode,
                    invoiceId: invoice.id,
                    accentColor: accentColor,
                    bankFontSize: 7.5 * fontSizeScale,
                    sectionTitleFontSize: 8 * fontSizeScale,
                    upiIdFontSize: 7 * fontSizeScale,
                    upiAmountFontSize: 7 * fontSizeScale,
                  ),
                  signatureImage != null
                      ? buildSignatureWidget(signatureImage, signaturePosition,
                          imageHeight: signatureSizePx,
                          labelFontSize: 9 * fontSizeScale)
                      : pw.SizedBox(),
                ]
              : [
                  signatureImage != null
                      ? buildSignatureWidget(signatureImage, signaturePosition,
                          imageHeight: signatureSizePx,
                          labelFontSize: 9 * fontSizeScale)
                      : pw.SizedBox(),
                  buildBankUpiRow(
                    bankAccount: bankAccount,
                    showUpiQr: showUpiQr,
                    upiId: upiId,
                    qrImageBytes: qrImageBytes,
                    qrLabel: qrLabel,
                    companyName: company?.name ?? '',
                    amount: invoice.balanceDue,
                    currencyCode: invoice.currencyCode,
                    invoiceId: invoice.id,
                    accentColor: accentColor,
                    bankFontSize: 7.5 * fontSizeScale,
                    sectionTitleFontSize: 8 * fontSizeScale,
                    upiIdFontSize: 7 * fontSizeScale,
                    upiAmountFontSize: 7 * fontSizeScale,
                  ),
                ],
        ),
      ],

      pw.SizedBox(height: 5),
      pw.Center(
        child: pw.Text(thankyouNote,
            style: pw.TextStyle(
                fontSize: PdfLayout.thankYouNoteFontSize * fontSizeScale,
                color: accentColor,
                fontStyle: pw.FontStyle.italic,
                fontWeight: pw.FontWeight.bold)),
      ),
      // ── Customer photos (empty when none) ──
      ...buildAttachmentsSection(invoice,
          pageFormat: pageFormat,
          asList: attachmentsAsList,
          fontSizeScale: fontSizeScale),
    ],
  );
}
