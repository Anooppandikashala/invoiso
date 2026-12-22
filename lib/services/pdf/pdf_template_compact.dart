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

pw.MultiPage buildCompactTemplate(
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
  double logoSizePx = 60,
  Uint8List? logoBytes,
  String thankYouNote = '',
  bool showFooterBranding = false,
  // "This is a computer-generated <title>." line; empty = off.
  String computerGeneratedNote = '',
  PdfColor? themeColor,
  Uint8List? signatureBytes,
  String signaturePosition = 'left',
  double signatureSizePx = 50,
  double previousBalanceDue = 0.0,
  bool showTotalQuantity = false,
  PdfPageFormat pageFormat = PdfPageFormat.a6,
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
  bool showCompanyName = true,
  bool showPan = true,
  bool showFssai = true,
  List<CompanyRegistration> companyRegistrations = const [],
  bool showAddress = true,
  bool showLogo = true,
  bool showCustomerBusinessName = true,
  bool showCustomerAddress = true,
  bool showCustomerGstin = true,
  CustomerFieldSettings customerFields = const CustomerFieldSettings(),
  bool showTimeInPdf = true,
  String pdfTimeFormat = '24',
}) {
  final accentColor = themeColor ?? PdfColors.black;
  final logoImage = logoBytes != null ? pw.MemoryImage(logoBytes) : null;
  final signatureImage =
      signatureBytes != null ? pw.MemoryImage(signatureBytes) : null;

  final double fontScale = pageFormat == PdfPageFormat.a6 ? 0.78 : 1.0;
  // Fonts use fontScale (page size) × user's PDF text size.
  final double textScale = fontScale * fontSizeScale;
  // Bank/UPI boxes (text and QR) follow the body text size.
  final double bankUpiScale = textScale;
  final double tableBaseFont = pageFormat == PdfPageFormat.a6
      ? compactPdfLayoutStyle.tableFontSize
      : 10 * fontScale;
  final double tableFontSize = tableBaseFont * tableItemsScale;
  final double tableHeaderFont = tableBaseFont * tableHeaderScale;
  final double cellPaddingH = pageFormat == PdfPageFormat.a6
      ? compactPdfLayoutStyle.tableHorizontalPadding
      : 6.0;
  final double cellPaddingV = pageFormat == PdfPageFormat.a6
      ? compactPdfLayoutStyle.tableVerticalPadding
      : (8 * fontScale).clamp(4.0, 8.0);
  final double totalsFontSize = compactPdfLayoutStyle.totalsFontSize * fontScale * totalsScale;
  final double headerFont = compactPdfLayoutStyle.titleFontSize * fontScale * companyNameScale;
  final double labelFont = compactPdfLayoutStyle.subtitleFontSize * fontScale * docTitleScale;
  final double addressFont = compactPdfLayoutStyle.subtitleFontSize * textScale;
  final double sectionHeaderFont = compactPdfLayoutStyle.subtitleFontSize * textScale;
  final double bodyFont = compactPdfLayoutStyle.bodyFontSize * textScale;
  final double pageMargin = pageFormat == PdfPageFormat.a6 ? 12.0 : 20.0;

  final title = (invoice.invoiceTitle?.trim().isNotEmpty ?? false)
      ? invoice.invoiceTitle!.toUpperCase()
      : invoice.type.toUpperCase();

  final totalQty = showTotalQuantity
      ? invoice.items.fold<double>(0, (s, i) => s + i.quantity)
      : 0.0;
  // final qtyLabel = (invoice.quantityLabel?.isNotEmpty == true)
  //     ? invoice.quantityLabel!
  //     : 'Qty';
  final compactLogoSize = pageFormat == PdfPageFormat.a6
      ? logoSizePx * compactPdfLayoutStyle.logoScale
      : logoSizePx;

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
      margin: pageMargins.apply(pw.EdgeInsets.all(pageMargin)),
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
      margin: pw.EdgeInsets.only(top: compactPdfLayoutStyle.footerTopMargin),
      child: withComputerGeneratedNote(computerGeneratedNote, pw.Text(
        showFooterBranding
            ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
            : "Page ${context.pageNumber} of ${context.pagesCount}",
        style: pw.TextStyle(
          fontSize: compactPdfLayoutStyle.footerBrandingFontSize * fontSizeScale,
          color: PdfColors.grey600,
        ),
      )),
    ),
    build: (context) => [
      // ── Header + invoice details ──
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          if (showLogo && logoImage != null && logoPosition == LogoPosition.left) ...[
            buildCompanyLogo(logoImage, size: compactLogoSize),
            pw.SizedBox(width: compactPdfLayoutStyle.headerGap),
          ],
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  title,
                  style: pw.TextStyle(
                    fontSize: labelFont,
                    fontWeight: pw.FontWeight.bold,
                    color: accentColor,
                  ),
                ),
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Expanded(
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            showCompanyName ? (company?.name ?? '') : '',
                            style: pw.TextStyle(
                                fontSize: headerFont,
                                fontWeight: pw.FontWeight.bold),
                          ),
                          if (showAddress && (company?.address ?? '').isNotEmpty)
                            pw.Text(company!.address,
                                style: pw.TextStyle(
                                    fontSize: addressFont,
                                    color: PdfColors.grey700)),
                          if (showPhone && (company?.phone ?? '').isNotEmpty)
                            pw.Text('Phone: ${company!.phone}',
                                style: pw.TextStyle(
                                    fontSize: addressFont,
                                    color: PdfColors.grey700)),
                          for (final line
                              in allCompanyIds ? [companyIdLine] : companyIdParts)
                            pw.Text(line,
                                style: pw.TextStyle(
                                    fontSize: addressFont,
                                    color: PdfColors.grey700)),
                          if (companyRegistrations.isNotEmpty)
                            companyRegistrationsWrap(
                                companyRegistrations,
                                pw.TextStyle(
                                    fontSize: addressFont,
                                    color: PdfColors.grey700)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (logoImage != null && logoPosition == LogoPosition.right) ...[
            pw.SizedBox(width: compactPdfLayoutStyle.headerGap),
            buildCompanyLogo(logoImage, size: compactLogoSize),
          ],
        ],
      ),
      pw.SizedBox(height: 4),

      // ── Bill To / Invoice Details — full width, below the logo + company
      // block (A6 is too narrow to split it three ways beside the logo) ──
      pw.Container(
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
        ),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(
              child: pw.Container(
                padding:
                    pw.EdgeInsets.all(compactPdfLayoutStyle.headerPadding),
                decoration: const pw.BoxDecoration(
                  border: pw.Border(
                    right: pw.BorderSide(color: PdfColors.grey400, width: 0.5),
                  ),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('Bill To:',
                        style: pw.TextStyle(
                            fontSize: sectionHeaderFont,
                            fontWeight: pw.FontWeight.bold)),
                    pw.SizedBox(height: 1),
                    pw.Text(invoice.customer.name,
                        style: pw.TextStyle(fontSize: bodyFont)),
                    if (showCustomerBusinessName &&
                        invoice.customer.businessName.isNotEmpty)
                      pw.Text(invoice.customer.businessName,
                          style: pw.TextStyle(
                              fontSize: addressFont,
                              color: PdfColors.grey700)),
                    if (showCustomerAddress &&
                        invoice.customer.address.isNotEmpty)
                      pw.Text(invoice.customer.address,
                          style: pw.TextStyle(
                              fontSize: addressFont,
                              color: PdfColors.grey700)),
                    if (showTaxId &&
                        showCustomerGstin &&
                        invoice.customer.gstin.isNotEmpty)
                      pw.Text(
                          '${taxLabel(company?.country)}: ${invoice.customer.gstin}',
                          style: pw.TextStyle(
                              fontSize: addressFont,
                              color: PdfColors.grey700)),
                    for (final (label, value) in gstSupplyLines(invoice, showGst: showGst))
                      pw.Text('$label: $value',
                          style: pw.TextStyle(
                              fontSize: addressFont,
                              color: PdfColors.grey700)),
                    for (final line in customerExtraLines(
                        invoice.customer, customerFields, invoice.date, datePattern))
                      pw.Text(line,
                          style: pw.TextStyle(
                              fontSize: addressFont,
                              color: PdfColors.grey700)),
                    // A6 is too narrow for a third column: Ship To stacks
                    // under Bill To in the same cell.
                    if (showShipTo(invoice.customer, customerFields)) ...[
                      pw.SizedBox(height: 3),
                      pw.Text('Ship To:',
                          style: pw.TextStyle(
                              fontSize: sectionHeaderFont,
                              fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 1),
                      for (final line in shipToLines(invoice.customer))
                        pw.Text(line,
                            style: pw.TextStyle(
                                fontSize: addressFont,
                                color: PdfColors.grey700)),
                    ],
                  ],
                ),
              ),
            ),
            pw.Expanded(
              child: pw.Padding(
                padding:
                    pw.EdgeInsets.all(compactPdfLayoutStyle.headerPadding),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('Invoice Details:',
                        style: pw.TextStyle(
                            fontSize: sectionHeaderFont,
                            fontWeight: pw.FontWeight.bold)),
                    pw.SizedBox(height: 1),
                    if (invoice.pdfNumberText(invoicePrefix, showLeadingZeros: showLeadingZeros) != null)
                      pw.Text(
                          'No: ${invoice.pdfNumberText(invoicePrefix, showLeadingZeros: showLeadingZeros)}',
                          style: pw.TextStyle(fontSize: addressFont)),
                    pw.Text(
                        'Date: ${formatPdfDateTime(invoice.date, datePattern, showTime: showTimeInPdf, timeFormat: pdfTimeFormat)}',
                        style: pw.TextStyle(fontSize: addressFont)),
                    if (invoice.dueDate != null)
                      pw.Text(
                          'Due: ${formatPdfDate(invoice.dueDate!, datePattern)}',
                          style: pw.TextStyle(fontSize: addressFont)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      if (invoice.customFields.any((f) => f.value.trim().isNotEmpty)) ...[
        pw.SizedBox(height: 4),
        () {
          final filled = invoice.customFields
              .where((f) => f.value.trim().isNotEmpty)
              .toList();
          pw.Widget fieldCell(CustomFieldValue? f) => pw.Padding(
                padding: const pw.EdgeInsets.all(3),
                child: f == null
                    ? null
                    : pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(f.label,
                              style: pw.TextStyle(
                                  fontSize: addressFont,
                                  fontWeight: pw.FontWeight.bold)),
                          pw.Text(f.value, style: pw.TextStyle(fontSize: addressFont)),
                        ],
                      ),
              );
          return pw.Container(
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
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
      pw.SizedBox(height: 6),

      // ── Items Table ──
      buildInvoiceTable(
        invoice,
        InvoiceTemplate.compact,
        pageFormat,
        headerColor: PdfColors.grey200,
        textColor: PdfColors.black,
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
        tableFontSize: tableFontSize,
        tableHeaderFontSize: tableHeaderFont,
        columnScale: tableItemsScale > tableHeaderScale ? tableItemsScale : tableHeaderScale,
        cellPaddingH: cellPaddingH,
        cellPaddingV: cellPaddingV,
        showCgstSgst: showCgstSgst, showIgst: showIgst,
        showTaxColumn: showTaxColumn,
        totalQuantityText: showTotalQuantity && showQuantity
            ? '${totalQty == totalQty.roundToDouble() ? totalQty.toInt() : totalQty}'
            : null,
        watermarkBytes: fullPageWatermark ? null : watermarkBytes,
        watermarkOpacity: watermarkOpacity,
        metadataColumns: metadataColumns,
        columnLabels: columnLabels,
        metadataDatePattern: datePattern,
      ),

      pw.SizedBox(height: 2),

      // ── Totals ──
      pw.Align(
        alignment: pw.Alignment.centerRight,
        child: buildEnhancedTotals(
          invoice,
          PdfColors.grey100,
          PdfColors.black,
          accentColor,
          currencySymbol,
          previousBalanceDue: previousBalanceDue,
          fontSize: totalsFontSize,
          compact: true,
          compactScale: totalsScale,
          showCgstSgst: showCgstSgst, showIgst: showIgst,
          showRoundOff: showRoundOff,
        ),
      ),

      // ── Credit / Debit Note info (against invoice, reason, refunds) ──
      if (returnInfoLines(invoice).isNotEmpty) ...[
        pw.SizedBox(height: 4),
        for (final l in returnInfoLines(invoice))
          pw.Text(l,
              style: pw.TextStyle(
                  fontSize: tableFontSize,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.grey700)),
      ],

      // ── Customer photos pointer (photos print on the Attachments page) ──
      if (invoice.pdfAttachments.isNotEmpty) ...[
        pw.SizedBox(height: 4),
        pw.Text(attachedPhotosNote(invoice.pdfAttachments.length),
            style: pw.TextStyle(
                fontSize: tableFontSize,
                fontWeight: pw.FontWeight.bold,
                color: accentColor)),
      ],

      // ── Signature + UPI/Bank ──
      if (signatureImage != null || (showUpiQr && (upiId != null || qrImageBytes != null)) || bankAccount != null) ...[
        pw.SizedBox(height: compactPdfLayoutStyle.signatureTopGap),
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
                    gap: 6,
                    qrSize: 50 * bankUpiScale,
                    bankFontSize: 5.2 * bankUpiScale,
                    sectionTitleFontSize: 5.8 * bankUpiScale,
                    sectionPadding: 4,
                    upiIdFontSize: 5 * bankUpiScale,
                    upiAmountFontSize: 5 * bankUpiScale,
                  ),
                  signatureImage != null
                      ? buildSignatureWidget(
                          signatureImage,
                          signaturePosition,
                          imageHeight: compactPdfLayoutStyle.signatureImageHeight *
                              (signatureSizePx / 50),
                          labelGap: compactPdfLayoutStyle.signatureLabelGap,
                          labelFontSize: compactPdfLayoutStyle.signatureLabelFontSize * fontSizeScale,
                        )
                      : pw.SizedBox(),
                ]
              : [
                  signatureImage != null
                      ? buildSignatureWidget(
                          signatureImage,
                          signaturePosition,
                          imageHeight: compactPdfLayoutStyle.signatureImageHeight *
                              (signatureSizePx / 50),
                          labelGap: compactPdfLayoutStyle.signatureLabelGap,
                          labelFontSize: compactPdfLayoutStyle.signatureLabelFontSize * fontSizeScale,
                        )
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
                    gap: 6,
                    qrSize: 50 * bankUpiScale,
                    bankFontSize: 5.2 * bankUpiScale,
                    sectionTitleFontSize: 5.8 * bankUpiScale,
                    sectionPadding: 4,
                    upiIdFontSize: 5 * bankUpiScale,
                    upiAmountFontSize: 5 * bankUpiScale,
                  ),
                ],
        ),
      ],

      if (thankYouNote.isNotEmpty) ...[
        pw.SizedBox(height: 8),
        pw.Center(
          child: pw.Text(thankYouNote,
              style: pw.TextStyle(
                  color: accentColor,
                  fontSize: (PdfLayout.thankYouNoteFontSize - 2) * textScale,
                  fontWeight: pw.FontWeight.bold)),
        ),
      ],
      // ── Customer photos (empty when none) ──
      ...buildAttachmentsSection(invoice,
          pageFormat: pageFormat,
          asList: attachmentsAsList,
          fontSizeScale: fontSizeScale,
          itemFontSize: tableFontSize),
    ],
  );
}
