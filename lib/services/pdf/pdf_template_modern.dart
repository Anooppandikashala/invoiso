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

pw.MultiPage buildModernTemplate(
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
  final style = modernPdfStyle.scaled(fontSizeScale);
  final accentColor = themeColor ?? PdfColors.blue600;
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
  // Modern's coloured bands run edge to edge (page margin 0), so the margins
  // setting sets the content's side padding; letterhead space goes on top.
  final hPad = pageMargins.presetPoints ?? PdfLayout.defaultHMargin;
  return pw.MultiPage(
    pageTheme: pw.PageTheme(
      pageFormat: pageFormat,
      theme: pdfTheme,
      margin: pw.EdgeInsets.only(top: pageMargins.letterheadTopPoints),
      buildBackground: fullPageWatermark
          ? (context) =>
              buildFullPageWatermark(watermarkBytes, watermarkOpacity)
          : null,
      buildForeground: invoice.status == 'declined'
          ? (context) => buildDeclinedStamp()
          : null,
    ),
    footer: (context) => pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      alignment: pw.Alignment.centerRight,
      child: withComputerGeneratedNote(computerGeneratedNote, pw.Text(
        showFooterBranding
            ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
            : "Page ${context.pageNumber} of ${context.pagesCount}",
        style: pw.TextStyle(fontSize: PdfLayout.footerBrandingFontSize * fontSizeScale, color: PdfColors.grey600),
      )),
    ),
    build: (context) => [
      pw.Container(
        color: accentColor,
        padding: pw.EdgeInsets.only(
            left: hPad,
            right: hPad,
            top: PdfLayout.defaultVMargin,
            bottom: PdfLayout.defaultVMargin-5),
        child: pw.Column(
          children: [
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                if (showLogo && logoImage != null && logoPosition == LogoPosition.left)
                  buildCompanyLogo(logoImage, size: logoSizePx),
                pw.Expanded(
                  flex: 2,
                  fit: pw.FlexFit.loose,
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(showCompanyName ? (company?.name ?? '') : '',
                          style: pw.TextStyle(
                              fontSize: modernPdfStyle.titleFontSize * companyNameScale,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.white)),
                      pw.SizedBox(height: style.headerGap),
                      if (showAddress)
                        pw.Text(company?.address ?? '',
                            style: pw.TextStyle(
                                color: PdfColors.white, fontSize: style.subtitleFontSize)),
                      if (showPhone)
                        pw.Text('Phone: ${company?.phone ?? ''}',
                            style: pw.TextStyle(
                                color: PdfColors.white, fontSize: style.subtitleFontSize)),
                      if (showEmail)
                        pw.Text('Email: ${company?.email ?? ''}',
                            style: pw.TextStyle(
                                color: PdfColors.white, fontSize: style.subtitleFontSize)),
                      if (showWebsite && (company?.website ?? '').isNotEmpty)
                        pw.Text(company!.website,
                            style: pw.TextStyle(
                                color: PdfColors.white, fontSize: style.subtitleFontSize)),
                    ],
                  ),
                ),
                if (showLogo && logoImage != null && logoPosition == LogoPosition.right)
                  buildCompanyLogo(logoImage, size: logoSizePx),
              ],
            ),
          ]
        ),
      ),
      if (companyIdLine.isNotEmpty || companyRegistrations.isNotEmpty)
      pw.Container(
        color: accentColor,
        padding: pw.EdgeInsets.only(
            left: hPad,
            right: hPad,
            top: 0,
            bottom: PdfLayout.defaultVMargin-5),
        child: pw.Center(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              for (final line in allCompanyIds ? [companyIdLine] : companyIdParts)
                pw.Text(line,
                    style: pw.TextStyle(
                        color: PdfColors.white,
                        fontStyle: pw.FontStyle.italic,
                        fontSize: style.subtitleFontSize)),
              if (companyRegistrations.isNotEmpty)
                companyRegistrationsWrap(
                    companyRegistrations,
                    pw.TextStyle(
                        color: PdfColors.white,
                        fontStyle: pw.FontStyle.italic,
                        fontSize: style.subtitleFontSize),
                    alignment: pw.WrapAlignment.center),
            ],
          ),
        ),
      ),
      pw.SizedBox(height: 2),
      pw.Center(child: pw.Text(title,
        style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: modernPdfStyle.typeFont * docTitleScale),),),
      pw.Padding(
        padding: pw.EdgeInsets.fromLTRB(
            hPad, 8, hPad, 8),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Container(
              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,
                borderRadius: pw.BorderRadius.circular(6),
              ),
              padding: const pw.EdgeInsets.all(10),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text("BILL TO",
                      style: pw.TextStyle(
                          fontSize: style.labelFontSize,
                          fontWeight: pw.FontWeight.bold,
                          color: accentColor)),
                  pw.SizedBox(height: 4),
                  pw.Text(invoice.customer.name,
                      style: pw.TextStyle(
                          fontSize: style.bodyFontSize, fontWeight: pw.FontWeight.bold)),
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
                            fontSize: style.bodyFontSize, fontStyle: pw.FontStyle.italic)),
                  for (final (label, value) in gstSupplyLines(invoice, showGst: showGst))
                    pw.Text('$label: $value',
                        style: pw.TextStyle(
                            fontSize: style.bodyFontSize, fontStyle: pw.FontStyle.italic)),
                  for (final line in customerExtraLines(
                      invoice.customer, customerFields, invoice.date, datePattern))
                    pw.Text(line,
                        style: pw.TextStyle(fontSize: style.bodyFontSize)),
                ],
              ),
            ),
            if (showShipTo(invoice.customer, customerFields))
              pw.Container(
                decoration: pw.BoxDecoration(
                  color: PdfColors.grey100,
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                padding: const pw.EdgeInsets.all(10),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text("SHIP TO",
                        style: pw.TextStyle(
                            fontSize: style.labelFontSize,
                            fontWeight: pw.FontWeight.bold,
                            color: accentColor)),
                    pw.SizedBox(height: 4),
                    for (final line in shipToLines(invoice.customer))
                      pw.Text(line,
                          style: pw.TextStyle(fontSize: style.bodyFontSize)),
                  ],
                ),
              ),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                if (invoice.pdfNumberText(invoicePrefix, showLeadingZeros: showLeadingZeros) != null)
                  pw.Text(
                      "#: ${invoice.pdfNumberText(invoicePrefix, showLeadingZeros: showLeadingZeros)}",
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold, fontSize: style.bodyFontSize)),
                pw.Text(
                    "Date: ${formatPdfDateTime(invoice.date, datePattern, showTime: showTimeInPdf, timeFormat: pdfTimeFormat)}",
                    style: pw.TextStyle(fontSize: style.bodyFontSize)),
                if (invoice.dueDate != null)
                  pw.Text(
                      "Due Date: ${formatPdfDate(invoice.dueDate!, datePattern)}",
                      style: pw.TextStyle(fontSize: style.bodyFontSize)),
              ],
            ),
          ],
        ),
      ),

      if (invoice.customFields.any((f) => f.value.trim().isNotEmpty))
        pw.Padding(
          padding: pw.EdgeInsets.fromLTRB(
              hPad, 0, hPad, 8),
          child: () {
            final filled = invoice.customFields
                .where((f) => f.value.trim().isNotEmpty)
                .toList();
            pw.Widget fieldCell(CustomFieldValue? f) => pw.Padding(
                  padding: const pw.EdgeInsets.only(top: 4),
                  child: f == null
                      ? null
                      : pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(f.label,
                                style: pw.TextStyle(
                                    fontSize: style.bodyFontSize - 1,
                                    fontWeight: pw.FontWeight.bold,
                                    color: accentColor)),
                            pw.Text(f.value,
                                style: pw.TextStyle(fontSize: style.bodyFontSize)),
                          ],
                        ),
                );
            return pw.Container(
              decoration: pw.BoxDecoration(
                color: PdfColors.grey100,
                borderRadius: pw.BorderRadius.circular(6),
              ),
              padding: const pw.EdgeInsets.all(10),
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
        ),

      pw.SizedBox(height: 3),

      pw.Padding(
        padding: pw.EdgeInsets.symmetric(horizontal: hPad),
        child: buildInvoiceTable(invoice,
            InvoiceTemplate.modern,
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
            tableFontSize: modernPdfStyle.tableFontSize * tableItemsScale,
            tableHeaderFontSize: modernPdfStyle.tableFontSize * tableHeaderScale,
            columnScale: tableItemsScale > tableHeaderScale ? tableItemsScale : tableHeaderScale,
            cellPaddingH: style.cellPaddingH,
            cellPaddingV: style.cellPaddingV,
            showCgstSgst: showCgstSgst, showIgst: showIgst,
            showTaxColumn: showTaxColumn,
            metadataColumns: metadataColumns,
            columnLabels: columnLabels,
            metadataDatePattern: datePattern,),
      ),

      pw.SizedBox(height: 5),

      pw.Padding(
        padding: pw.EdgeInsets.symmetric(horizontal: hPad),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(child: buildAdditionalNotes(invoice, fontSize: 10 * fontSizeScale, accentColor: accentColor)),
            pw.SizedBox(width: 20),
            buildEnhancedTotals(
              invoice,
              PdfColors.blue200,
              PdfColors.black,
              accentColor,
              currencySymbol,
              previousBalanceDue: previousBalanceDue,
              showCgstSgst: showCgstSgst, showIgst: showIgst,
              showRoundOff: showRoundOff,
              fontSize: modernPdfStyle.totalsFontSize * totalsScale
            ),
          ],
        ),
      ),

      if (signatureImage != null || (showUpiQr && (upiId != null || qrImageBytes != null)) || bankAccount != null) ...[
        pw.SizedBox(height: 16),
        pw.Padding(
          padding: pw.EdgeInsets.symmetric(horizontal: hPad),
          child: pw.Row(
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
        ),
      ],

      pw.Spacer(),

      pw.Container(
        color: accentColor,
        padding: pw.EdgeInsets.all(PdfLayout.defaultHMargin - 12),
        child: pw.Center(
          child: pw.Text(thankyouNote,
              style: pw.TextStyle(
                  color: PdfColors.white,
                  fontSize: PdfLayout.thankYouNoteFontSize * fontSizeScale,
                  fontWeight: pw.FontWeight.bold)),
        ),
      ),
      // ── Customer photos (empty when none) ──
      ...buildAttachmentsSection(invoice,
          pageFormat: pageFormat,
          asList: attachmentsAsList,
          fontSizeScale: fontSizeScale),
    ],
  );
}
