import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:invoiso/common/common.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/customer_field_settings.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/services/pdf/pdf_attachments_page.dart';
import 'package:invoiso/services/pdf/pdf_settings.dart';
import 'package:invoiso/utils/formatters.dart';
import 'pdf_widgets.dart';

/// Simple delivery challan (DeliveryNotePlan.md Phase 7b): Sl / Item / HSN /
/// Qty / Unit, total quantity, transport custom fields and a receiver's
/// signature box. [showValues] adds Rate / GST% / Amount and the taxable
/// value + tax + total (GST Rule 55); off = the no-price layout. Used for
/// delivery notes when the "Delivery note layout" setting is a Simple
/// challan, on any non-thermal paper size.
pw.MultiPage buildChallanTemplate(
  Invoice invoice,
  CompanyInfo? company,
  String invoicePrefix, {
  bool showValues = true,
  String currencySymbol = '',
  bool showCgstSgst = false,
  bool showIgst = false,
  bool showTaxColumn = true,
  bool showRoundOff = false,
  bool showGst = true,
  bool showTaxId = true,
  bool showHsn = true,
  String hsnLabel = 'HSN/SAC',
  bool showSlNo = true,
  bool showAliasName = false,
  bool showDescription = false,
  String datePattern = 'dd/MM/yyyy',
  bool showTimeInPdf = true,
  String pdfTimeFormat = '24',
  Uint8List? logoBytes,
  bool showLogo = true,
  double logoSizePx = 90,
  Uint8List? signatureBytes,
  double signatureSizePx = 50,
  bool showFooterBranding = true,
  // "This is a computer-generated <title>." line; empty = off.
  String computerGeneratedNote = '',
  PdfColor? themeColor,
  PdfPageFormat pageFormat = PdfPageFormat.a4,
  Map<String, String> columnLabels = const {},
  double fontSizeScale = 1.0,
  bool attachmentsAsList = false,
  pw.ThemeData? pdfTheme,
  PdfPageMargins pageMargins = const PdfPageMargins(),
  bool showLeadingZeros = true,
  bool showPhone = true,
  bool showEmail = true,
  bool showWebsite = true,
  bool showAddress = true,
  bool showCompanyName = true,
  bool showPan = true,
  bool showFssai = true,
  List<CompanyRegistration> companyRegistrations = const [],
  bool showCustomerBusinessName = true,
  bool showCustomerAddress = true,
  bool showCustomerPhone = true,
  bool showCustomerEmail = true,
  bool showCustomerGstin = true,
  CustomerFieldSettings customerFields = const CustomerFieldSettings(),
}) {
  // Below A4 width (A5, A6): title block under the company, smaller logo.
  // A6 also gets smaller text.
  final narrow = pageFormat.width < 500;
  final fs = (pageFormat.width < 400 ? 7.5 : 9.0) * fontSizeScale;
  final accent = themeColor ?? PdfColors.blueGrey800;
  final logo = showLogo && logoBytes != null ? pw.MemoryImage(logoBytes) : null;
  final signature =
      signatureBytes != null ? pw.MemoryImage(signatureBytes) : null;
  final title = (invoice.invoiceTitle?.trim().isNotEmpty ?? false)
      ? invoice.invoiceTitle!.toUpperCase()
      : invoice.type.toUpperCase();
  final number = invoice.pdfNumberText(invoicePrefix,
      showLeadingZeros: showLeadingZeros);
  final customer = invoice.customer;
  pw.TextStyle st({bool bold = false, double k = 1, PdfColor? color}) =>
      pw.TextStyle(
          fontSize: fs * k,
          fontWeight: bold ? pw.FontWeight.bold : null,
          color: color);
  pw.Widget label(String t) =>
      pw.Text(t, style: st(bold: true, k: 0.9, color: accent));
  String qtyText(double q) => q == q.roundToDouble()
      ? q.toInt().toString()
      : q.toStringAsFixed(2);

  final companyIds = [
    if (showTaxId && (company?.gstin ?? '').isNotEmpty)
      '${taxLabel(company?.country)}: ${company!.gstin}',
    if (showPan && (company?.panNumber ?? '').isNotEmpty)
      '${panLabel(company?.country)}: ${company!.panNumber}',
    if (showFssai &&
        (company?.fssaiCode ?? '').isNotEmpty &&
        isIndiaCountry(company?.country))
      'FSSAI: ${company!.fssaiCode}',
    ...companyRegistrations.map((r) => r.text),
  ];
  final contact = [
    if (showPhone && (company?.phone ?? '').isNotEmpty) 'Ph: ${company!.phone}',
    if (showEmail && (company?.email ?? '').isNotEmpty) company!.email,
    if (showWebsite && (company?.website ?? '').isNotEmpty) company!.website,
  ];

  final hsnCol =
      showHsn && invoice.items.any((i) => i.product.hsncode.trim().isNotEmpty);
  final unitCol = invoice.items.any((i) => i.effectiveUnit.trim().isNotEmpty);
  final qtyLabel = invoice.quantityLabel?.isNotEmpty == true
      ? invoice.quantityLabel!
      : 'Qty';
  final totalQty = invoice.items.fold(0.0, (s, i) => s + i.quantity);
  final taxCol = showValues &&
      showTaxColumn &&
      invoice.taxMode == TaxMode.perItem;
  // Column index after Sl / Item / [HSN] / Qty / [Unit].
  final valueStart = 3 + (hsnCol ? 1 : 0) + (unitCol ? 1 : 0);
  pw.Widget cell(String t,
          {bool bold = false, pw.TextAlign align = pw.TextAlign.left}) =>
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 3),
        child: pw.Text(t, style: st(bold: bold), textAlign: align),
      );
  final border = pw.TableBorder.all(color: PdfColors.grey500, width: 0.5);

  pw.Widget partyBox(String heading, List<String> lines) => pw.Expanded(
        child: pw.Container(
          padding: const pw.EdgeInsets.all(6),
          decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey500, width: 0.5)),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              label(heading),
              pw.SizedBox(height: 3),
              if (lines.isNotEmpty) pw.Text(lines.first, style: st(bold: true)),
              for (final l in lines.skip(1)) pw.Text(l, style: st()),
            ],
          ),
        ),
      );

  final docInfo = pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.end,
    children: [
      pw.Text(title, style: st(bold: true, k: 1.6, color: accent)),
      pw.SizedBox(height: 4),
      if (number != null) pw.Text('No.: $number', style: st(bold: true)),
      pw.Text(
          'Date: ${formatPdfDateTime(invoice.date, datePattern, showTime: showTimeInPdf, timeFormat: pdfTimeFormat)}',
          style: st()),
      // "Against Invoice: X dated …" for a linked note.
      for (final l in returnInfoLines(invoice)) pw.Text(l, style: st()),
    ],
  );

  final filledFields =
      invoice.customFields.where((f) => f.value.trim().isNotEmpty).toList();

  return pw.MultiPage(
    pageTheme: pw.PageTheme(
      pageFormat: pageFormat,
      theme: pdfTheme,
      margin: pageMargins.apply(pw.EdgeInsets.all(PdfLayout.defaultHMargin)),
      buildForeground: invoice.status == 'declined'
          ? (context) => buildDeclinedStamp(text: 'CANCELLED')
          : null,
    ),
    footer: (context) => pw.Container(
      alignment: pw.Alignment.centerRight,
      margin: const pw.EdgeInsets.only(top: 10),
      child: withComputerGeneratedNote(context, computerGeneratedNote, pw.Text(
        showFooterBranding
            ? "Page ${context.pageNumber} of ${context.pagesCount}  -  Generated by Invoiso"
            : "Page ${context.pageNumber} of ${context.pagesCount}",
        style: pw.TextStyle(
            fontSize: PdfLayout.footerBrandingFontSize * fontSizeScale,
            color: PdfColors.grey600),
      )),
    ),
    build: (context) => [
      // ── Supplier | title, number, date ──
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          if (logo != null) ...[
            buildCompanyLogo(logo,
                size: narrow && logoSizePx > 50 ? 50 : logoSizePx),
            pw.SizedBox(width: 8),
          ],
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                if (showCompanyName)
                  pw.Text(company?.name ?? '', style: st(bold: true, k: 1.5)),
                if (showAddress && (company?.address ?? '').isNotEmpty)
                  pw.Text(company!.address, style: st()),
                if (contact.isNotEmpty)
                  pw.Text(contact.join('   '), style: st()),
                for (final l in companyIds) pw.Text(l, style: st()),
              ],
            ),
          ),
          if (!narrow) ...[
            pw.SizedBox(width: 8),
            docInfo,
          ],
        ],
      ),
      if (narrow) ...[
        pw.SizedBox(height: 6),
        pw.Align(alignment: pw.Alignment.centerRight, child: docInfo),
      ],
      pw.SizedBox(height: 8),

      // ── Consignee | Ship To ──
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          partyBox('CONSIGNEE', [
            customer.name,
            if (showCustomerBusinessName && customer.businessName.isNotEmpty)
              customer.businessName,
            if (showCustomerAddress && customer.address.isNotEmpty)
              customer.address,
            if (showCustomerPhone && customer.phone.isNotEmpty) customer.phone,
            if (showCustomerEmail && customer.email.isNotEmpty) customer.email,
            if (showTaxId && showCustomerGstin && customer.gstin.isNotEmpty)
              '${taxLabel(company?.country)}: ${customer.gstin}',
            for (final (l, v) in gstSupplyLines(invoice, showGst: showGst))
              '$l: $v',
            ...customerExtraLines(
                customer, customerFields, invoice.date, datePattern),
          ]),
          if (showShipTo(customer, customerFields)) ...[
            pw.SizedBox(width: 6),
            partyBox('SHIP TO', shipToLines(customer)),
          ],
        ],
      ),

      // ── Transport etc. (custom fields) ──
      if (filledFields.isNotEmpty) ...[
        pw.SizedBox(height: 6),
        pw.Table(
          border: border,
          children: [
            for (var i = 0; i < filledFields.length; i += 3)
              pw.TableRow(children: [
                for (var j = i; j < i + 3; j++)
                  j < filledFields.length
                      ? pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(filledFields[j].label,
                                  style: st(bold: true, k: 0.9)),
                              pw.Text(filledFields[j].value, style: st()),
                            ],
                          ),
                        )
                      : pw.SizedBox(),
              ]),
          ],
        ),
      ],
      pw.SizedBox(height: 8),

      // ── Items: no prices ──
      pw.Table(
        border: border,
        columnWidths: {
          0: const pw.FixedColumnWidth(28),
          1: const pw.FlexColumnWidth(5),
          if (hsnCol) 2: const pw.FlexColumnWidth(1.8),
          (hsnCol ? 3 : 2): const pw.FlexColumnWidth(1.2),
          if (unitCol) (hsnCol ? 4 : 3): const pw.FlexColumnWidth(1.2),
          if (showValues) ...{
            valueStart: const pw.FlexColumnWidth(1.6),
            if (taxCol) valueStart + 1: const pw.FlexColumnWidth(1),
            valueStart + (taxCol ? 2 : 1): const pw.FlexColumnWidth(1.8),
          },
        },
        children: [
          pw.TableRow(
            decoration: const pw.BoxDecoration(color: PdfColors.grey200),
            repeat: true,
            children: [
              cell(showSlNo ? (columnLabels['slNo'] ?? 'Sl') : '', bold: true),
              cell(columnLabels['item'] ?? 'Item Name', bold: true),
              if (hsnCol) cell(hsnLabel, bold: true),
              cell(qtyLabel, bold: true, align: pw.TextAlign.right),
              if (unitCol) cell('Unit', bold: true),
              if (showValues) ...[
                cell(columnLabels['price'] ?? 'Rate',
                    bold: true, align: pw.TextAlign.right),
                if (taxCol)
                  cell(showGst ? 'GST%' : (columnLabels['tax'] ?? 'Tax%'),
                      bold: true, align: pw.TextAlign.right),
                cell(columnLabels['total'] ?? 'Amount',
                    bold: true, align: pw.TextAlign.right),
              ],
            ],
          ),
          for (var i = 0; i < invoice.items.length; i++)
            pw.TableRow(children: [
              cell(showSlNo ? '${i + 1}' : ''),
              pw.Padding(
                padding:
                    const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(invoice.items[i].product.displayName(showAliasName),
                        style: st()),
                    if (showDescription &&
                        invoice.items[i].printedDescription.isNotEmpty)
                      pw.Text(invoice.items[i].printedDescription,
                          style: st(k: 0.85, color: PdfColors.grey700)),
                  ],
                ),
              ),
              if (hsnCol) cell(invoice.items[i].product.hsncode),
              cell(qtyText(invoice.items[i].quantity),
                  align: pw.TextAlign.right),
              if (unitCol) cell(invoice.items[i].effectiveUnit),
              if (showValues) ...[
                cell(AmountFormat.money(invoice.items[i].effectivePrice),
                    align: pw.TextAlign.right),
                if (taxCol)
                  cell(
                      '${AppFormatters.formatTaxRate(invoice.items[i].product.tax_rate)}%',
                      align: pw.TextAlign.right),
                cell(AmountFormat.money(invoice.items[i].total),
                    align: pw.TextAlign.right),
              ],
            ]),
          pw.TableRow(children: [
            cell(''),
            cell('Total $qtyLabel', bold: true),
            if (hsnCol) cell(''),
            cell(qtyText(totalQty), bold: true, align: pw.TextAlign.right),
            if (unitCol) cell(''),
            if (showValues) ...[
              cell(''),
              if (taxCol) cell(''),
              cell(''),
            ],
          ]),
        ],
      ),

      // ── Taxable value, tax, total (GST Rule 55) ──
      if (showValues) ...[
        pw.SizedBox(height: 6),
        pw.Align(
          alignment: pw.Alignment.centerRight,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.SizedBox(
                width: 200,
                child: pdfTotalRow(
                    'Taxable Value',
                    '$currencySymbol ${AmountFormat.money(invoice.subtotal + invoice.taxableChargesTotal)}',
                    fontSize: fs),
              ),
              buildEnhancedTotals(invoice, PdfColors.grey200, PdfColors.black,
                  accent, currencySymbol,
                  fontSize: fs,
                  showCgstSgst: showCgstSgst,
                  showIgst: showIgst,
                  showRoundOff: showRoundOff),
            ],
          ),
        ),
      ],

      if ((invoice.notes ?? '').trim().isNotEmpty) ...[
        pw.SizedBox(height: 8),
        label('NOTES'),
        pw.Text(invoice.notes!.trim(), style: st()),
      ],
      pw.SizedBox(height: 16),

      // ── Receiver | supplier signatures ──
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.end,
        children: [
          pw.Expanded(
            child: pw.Container(
              height: signatureSizePx + 40,
              padding: const pw.EdgeInsets.all(6),
              decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey500, width: 0.5)),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Received the above goods in good condition.',
                      style: st(k: 0.9)),
                  pw.Text("Receiver's Signature", style: st(bold: true)),
                ],
              ),
            ),
          ),
          pw.SizedBox(width: 16),
          pw.Expanded(
            child: pw.Container(
              height: signatureSizePx + 40,
              padding: const pw.EdgeInsets.all(6),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('For ${company?.name ?? ''}', style: st(bold: true)),
                  if (signature != null)
                    pw.Image(signature, height: signatureSizePx),
                  pw.Text('Authorised Signatory', style: st()),
                ],
              ),
            ),
          ),
        ],
      ),
      ...buildAttachmentsSection(invoice,
          pageFormat: pageFormat,
          asList: attachmentsAsList,
          fontSizeScale: fontSizeScale),
    ],
  );
}
