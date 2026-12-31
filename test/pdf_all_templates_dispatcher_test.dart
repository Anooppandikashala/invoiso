// Debugging note: the app's preview/print buttons wrap PDF generation in a
// try/catch and only surface `e.toString()` in a SnackBar — no stack trace,
// no file/line. This test calls the exact same dispatcher the app calls
// (PDFService.generateInvoicePDFWithSettings) for every template, uncaught,
// so a broken template fails loudly here with a full stack trace instead of
// silently in production. To debug a fresh "Error previewing PDF: ..."
// report: reproduce it by adding/adjusting a case below and reading the
// first `package:invoiso/...` frame in the failure — that's the real bug
// site, everything below it (package:pdf/, package:flutter/) is library
// plumbing.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:pdf/widgets.dart' as pw;
import 'package:qr/qr.dart';
// ignore: implementation_imports
import 'package:pdf/src/pdf/obj/object_stream.dart';

import 'test_pdf_font_service.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/custom_field_def.dart';
import 'package:invoiso/models/custom_field_value.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/customer_field_settings.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_attachment.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/invoice_payment.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/services/pdf/pdf_service.dart';
import 'package:invoiso/services/pdf/pdf_settings.dart';
import 'package:invoiso/services/templates/active_template_pack.dart';
import 'package:invoiso/utils/formatters.dart';

final _company = CompanyInfo(
  name: 'MADATHIL HARDWARE',
  address: 'PALOLIKKUND ROAD VALAPURAM',
  phone: '9778146009',
  email: '',
  website: '',
  gstin: '32CHMPN7497M1ZF',
  fssaiCode: 'ABDDDGGGHHHJJJ',
  panNumber: 'ASDWERTYUG',
  country: 'India',
);

// 25 items so the invoice spans multiple physical pages — exercises
// MultiPage overflow/pagination, not just the single-page case.
List<InvoiceItem> _sampleItems() => List.generate(25, (i) {
      final product = Product(
        id: 'p${i + 1}',
        name: 'CEMENT ACC ${i + 1}',
        description: i % 3 == 0
            ? ''
            : 'Premium grade cement, weather-resistant packaging, sourced from certified plant batch ${i + 1}.',
        price: 370 + i * 5,
        stock: 10,
        hsncode: '2523',
        tax_rate: 18,
      );
      return InvoiceItem(product: product, quantity: 1 + (i % 5));
    });

Invoice _sampleInvoice() {
  return Invoice(
    id: 'inv1',
    invoiceNumber: '212',
    customer: Customer(
      id: 'c1',
      name: 'HAMEED PT ZAMZAM',
      email: '',
      phone: '',
      address: 'PULAKKATTUTHODI PERINTHALMANNA',
      gstin: '',
    ),
    items: _sampleItems(),
    date: DateTime(2026, 7, 17, 9, 25, 13),
    type: 'Invoice',
    taxRate: 0.18,
    taxMode: TaxMode.perItem,
    notes: 'Here is a short sample of structured \nstudy notes based on a basic topic,\nplant photosynthesis. You can use this clean layout for school or work',
  );
}

extension InvoiceTemplateExtension on InvoiceTemplate {
  String get displayName {
    switch (this) {
      case InvoiceTemplate.classic:
        return 'Classic';
      case InvoiceTemplate.modern:
        return 'Modern';
      case InvoiceTemplate.minimal:
        return 'Minimal';
      case InvoiceTemplate.executive:
        return 'Executive';
      case InvoiceTemplate.compact:
        return 'Compact (A6)';
      case InvoiceTemplate.thermal:
        return 'Thermal Receipt';
      case InvoiceTemplate.gridClassic:
        return 'Grid Classic';
    }
  }
}

// PageSize each template is actually allowed to render at
// (see InvoiceTemplatePageSizeExtension.supportsPageSize in common.dart).
PageSize _pageSizeFor(InvoiceTemplate template) => switch (template) {
      InvoiceTemplate.compact => PageSize.a6,
      InvoiceTemplate.thermal => PageSize.thermal80,
      _ => PageSize.a4,
    };

const _logoVariants = {
  'square': 'assets/images/demo_logo.png',
  'wide': 'assets/images/wide_logo.png',
};

PdfGenerationSettings _settings({
  required InvoiceTemplate template,
  required PageSize pageSize,
  required pw.ThemeData pdfTheme,
  required Uint8List logoBytes,
  required Uint8List watermarkBytes,
  required Uint8List signatureBytes,
  bool landscape = false,
  double fontSizeScale = 1.0,
  // Section scales; null = same as overall, like PDFService resolves them.
  double? sectionScale,
  bool attachmentsAsList = false,
  List<PaymentQrEntry>? paymentQrEntries,
  CompanyInfo? company,
  CustomerFieldSettings customerFields = const CustomerFieldSettings(),
  Map<String, bool> metadataColumns = const {},
  bool showRoundOff = false,
  Map<String, dynamic>? blockLayout,
  pw.ThemeData? pdfMonoTheme,
  bool deliveryNoteSimpleChallan = false,
  bool deliveryNoteHidePrices = false,
  List<CompanyRegistration> companyRegistrations = const [],
}) {
  return PdfGenerationSettings(
    company: company ?? _company,
    template: template,
    invoicePrefix: 'INV-',
    showGst: true,
    showQuantity: true,
    showDiscount: true,
    showTypeTag: true,
    businessType: BusinessType.both,
    upiEntries: const [
      UpiEntry(
          label: 'HDFC Bank', id: 'business@okhdfcbank', isDefault: true),
    ],
    showQrStr: 'true',
    showBankDetails: true,
    bankAccounts: const [
      BankAccount(
        label: 'Business Account',
        bankName: 'HDFC Bank',
        accountNumber: '123456789012',
        ifscCode: 'HDFC0001234',
        isDefault: true,
      ),
    ],
    logoPosition: LogoPosition.left,
    logoSizePx: 80,
    logoBytes: logoBytes,
    signatureBytes: signatureBytes,
    thankYouNote: 'Thank you for your business!',
    datePattern: 'dd/MM/yyyy',
    showFooterBranding: true,
    themeColor: null,
    showPreviousBalance: true,
    pageFormat: PDFService.pageSizeToFormat(pageSize),
    pageSize: pageSize,
    showTotalQuantity: true,
    pdfTheme: pdfTheme,
    watermarkBytes: watermarkBytes,
    watermarkOpacity: 0.05,
    signaturePosition: 'right',
    descriptionNewLine: true,
    showCgstSgst: true,
    showDescription: true,
    landscape: landscape,
    fontSizeScale: fontSizeScale,
    companyNameScale: sectionScale ?? fontSizeScale,
    docTitleScale: sectionScale ?? fontSizeScale,
    tableHeaderScale: sectionScale ?? fontSizeScale,
    tableItemsScale: sectionScale ?? fontSizeScale,
    totalsScale: sectionScale ?? fontSizeScale,
    attachmentsAsList: attachmentsAsList,
    deliveryNoteSimpleChallan: deliveryNoteSimpleChallan,
    deliveryNoteHidePrices: deliveryNoteHidePrices,
    companyRegistrations: companyRegistrations,
    paymentQrFromImage: paymentQrEntries != null,
    paymentQrEntries: paymentQrEntries ?? const [],
    customerFields: customerFields,
    metadataColumns: metadataColumns,
    showRoundOff: showRoundOff,
    blockLayout: blockLayout,
    pdfMonoTheme: pdfMonoTheme,
  );
}

// ---------------------------------------------------------------------------
// Worst case: every optional section filled at once (made-up data, same as
// the private template-pack PREVIEW_FULL check) — 13 invoice custom fields
// (one multi-line), ship-to, place of supply + reverse charge, customer
// age/DOB/gender + custom fields, 8-digit HSN, type tags, metadata columns,
// taxable + plain extra charges, a part payment, previous balance, round-off.
// ---------------------------------------------------------------------------

final _worstCompany = CompanyInfo(
  name: 'EXAMPLE TRADERS PVT LTD',
  address: '12 Sample Street, Market Road, Kochi, Kerala - 682001',
  phone: '+91 98765 00000',
  email: 'accounts@example.com',
  website: 'www.example.com',
  gstin: '32AAACE1234F1Z5',
  panNumber: 'AAACE1234F',
  fssaiCode: '11223344556677',
  country: 'India',
);

CustomFieldValue _cf(String label, String value) =>
    CustomFieldValue(defId: 'f-$label', label: label, value: value);

const _worstCustomerFields = CustomerFieldSettings(
  age: true,
  dob: true,
  gender: true,
  shipping: true,
  customFields: true,
  customFieldDefs: [
    CustomFieldDef(id: 'f-Customer Code', label: 'Customer Code', sortOrder: 0),
    CustomFieldDef(id: 'f-Loyalty Tier', label: 'Loyalty Tier', sortOrder: 1),
    CustomFieldDef(id: 'f-Contact Person', label: 'Contact Person', sortOrder: 2),
  ],
);

const _worstMetadataColumns = {'batchNumber': true, 'expiryDate': true};

const _worstProducts = [
  ('Steel hinge 4 inch', '8302', 'pcs', 85.0, 18.0),
  ('PVC pipe 1 inch, 6 m', '3917', 'nos', 240.0, 18.0),
  ('Wall putty 20 kg', '3214', 'bag', 720.0, 18.0),
  ('LED bulb 9 W', '8539', 'pcs', 99.0, 12.0),
  ('Copper wire 1.5 sq mm, 90 m', '8544', 'roll', 1650.0, 18.0),
  ('Cement 50 kg (OPC 53)', '2523', 'bag', 395.0, 28.0),
  ('Paint brush 3 inch', '9603', 'pcs', 65.0, 12.0),
  ('Door lock, stainless', '8301', 'pcs', 540.0, 18.0),
  ('Wood screws 1 inch (100)', '7318', 'box', 120.0, 18.0),
  ('Installation charges', '9954', 'hrs', 450.0, 18.0),
];

Invoice _worstCaseInvoice() {
  final items = <InvoiceItem>[
    for (var i = 0; i < 28; i++)
      () {
        final (name, shortHsn, unit, price, tax) =
            _worstProducts[i % _worstProducts.length];
        final hsn = '${shortHsn}1090'; // 8-digit HSN
        final id = 'w-p${i % _worstProducts.length}';
        return InvoiceItem(
          product: Product(
            id: id,
            name: name,
            description: '',
            price: price,
            stock: 999,
            hsncode: hsn,
            tax_rate: tax,
            unit: unit,
            type: hsn.startsWith('99') ? 'service' : 'product',
          ),
          quantity: (i % 5) + 1.0,
          unitPrice: price,
          unit: unit,
          description: i % 7 == 0 ? 'Batch B-${100 + i}, colour as per sample' : null,
          discount: i % 4 == 0 ? 5.0 : 0.0,
          discountIsPercent: true,
          metadata: ProductMetadata(productId: id)
            ..batchNumber = 'B-${100 + i}'
            ..expiryDate = '31/12/2027',
        );
      }(),
  ];
  return Invoice(
    id: 'worst-inv',
    invoiceNumber: '0042',
    customer: Customer(
      id: 'worst-c1',
      name: 'Sample Customer',
      businessName: 'Sample Customer Co.',
      email: 'purchase@example.org',
      phone: '+91 91234 00000',
      address: '45 Example Nagar, Thrissur, Kerala - 680001',
      gstin: '32AABCS5678K1Z2',
      shippingSameAsBilling: false,
      shippingName: 'Sample Customer Warehouse',
      shippingPhone: '+91 91234 11111',
      shippingAddress: 'Plot 7, Example Industrial Estate, Kalamassery, Kerala - 683104',
      dob: '1990-06-15',
      gender: 'female',
      customFields: [
        _cf('Customer Code', 'C-0042'),
        _cf('Loyalty Tier', 'Gold'),
        _cf('Contact Person', 'Example Manager'),
      ],
    ),
    items: items,
    date: DateTime(2026, 11, 26, 10, 30),
    dueDate: DateTime(2026, 12, 11),
    type: 'Invoice',
    taxMode: TaxMode.perItem,
    currencyCode: 'INR',
    currencySymbol: '₹',
    additionalCosts: const [
      AdditionalCost(label: 'Freight', amount: 350, taxable: true, taxRate: 18, hsn: '9965'),
      AdditionalCost(label: 'Packing', amount: 120),
    ],
    notes: 'Goods once sold will not be taken back. Payment due within 15 days. Subject to Kochi jurisdiction.',
    placeOfSupply: '32',
    reverseCharge: true,
    customFields: [
      _cf('Delivery Note', 'DN-118'), _cf('Mode/Terms of Payment', '15 days credit'),
      _cf('Reference No. & Date', 'REF-77 / 20/11/2026'), _cf('Other References', 'Quote Q-31'),
      _cf("Buyer's Order No.", 'PO-5521'), _cf("Buyer's Order Date", '18/11/2026'),
      _cf('Dispatch Doc No.', 'DD-904'), _cf('Delivery Note Date', '25/11/2026'),
      _cf('Dispatched Through', 'Example Logistics'), _cf('Destination', 'Kalamassery'),
      _cf('Bill of Lading/LR-RR No.', 'LR-66120'), _cf('Motor Vehicle No.', 'KL-07-AB-1234'),
      _cf('Terms of Delivery', 'Door delivery\nUnloading by buyer\nInsurance by seller'),
    ],
    // Part payment: balance stays due, so the payment QR still prints.
    payments: [
      InvoicePayment(id: 'pay-1', invoiceId: 'worst-inv', invoiceNumber: '0042', receiptNumber: 'R-0042',
          amountPaid: 20000, taxAmountPaid: 0, previouslyPaid: 0, balanceAfter: 0, datePaid: DateTime(2026, 11, 26)),
    ],
  );
}

// Long format: the worst case with 60 lines, long names / addresses / terms
// and lakh amounts (made-up data).
final _longCompany = CompanyInfo(
  name: 'EXAMPLE INTERNATIONAL TRADERS AND BUILDING MATERIALS PRIVATE LIMITED',
  address: 'Door No. 12/345-A, Second Floor, Sample Commercial Complex, Near Example Junction, Market Road, '
      'Kochi, Ernakulam District, Kerala - 682001',
  phone: '+91 98765 00000, +91 98765 11111',
  email: 'accounts.department@example-traders.com',
  website: 'www.example-international-traders.com',
  gstin: '32AAACE1234F1Z5',
  panNumber: 'AAACE1234F',
  fssaiCode: '11223344556677',
  country: 'India',
);

Invoice _longInvoice() {
  final invoice = _worstCaseInvoice();
  final base = invoice.items;
  const names = [
    'Heavy duty stainless steel butt hinge 4 inch with ball bearing, satin finish, pack of 12 with screws',
    'Paint brush 3 inch',
    'SKU-EXAMPLE-LONG-CODE-WITHOUT-ANY-SPACES-0123456789',
  ];
  invoice
    ..customer = Customer(
      id: 'long-c1',
      name: 'Sample Customer Construction and Infrastructure Projects Private Limited',
      businessName: 'Sample Customer Group of Companies (South India Division)',
      email: 'purchase.department@sample-customer.example.org',
      phone: '+91 91234 00000',
      address: 'Building No. 45/678, Third Floor, Example Nagar Extension, Behind Sample Bus Station, '
          'Thrissur, Kerala - 680001',
      gstin: '32AABCS5678K1Z2',
      shippingSameAsBilling: false,
      shippingName: 'Sample Customer Central Warehouse and Distribution Centre',
      shippingPhone: '+91 91234 11111',
      shippingAddress: 'Plot 7 and 8, Example Industrial Development Estate, Phase II, Kalamassery, '
          'Ernakulam District, Kerala - 683104',
      dob: '1990-06-15',
      gender: 'female',
      customFields: invoice.customer.customFields,
    )
    ..items = [
      for (var i = 0; i < 60; i++)
        () {
          final item = base[i % base.length];
          final price = item.product.price * 150;
          return InvoiceItem(
            product: Product(
              id: 'long-p$i',
              name: i < 28 && i % 4 == 0 ? names[i ~/ 4 % names.length] : item.product.name,
              description: '',
              price: price,
              stock: 999,
              hsncode: item.product.hsncode,
              tax_rate: item.product.tax_rate,
              unit: item.product.unit,
              type: item.product.type,
            ),
            quantity: item.quantity,
            unitPrice: price,
            unit: item.unit,
            description: i % 6 == 0
                ? 'Batch B-${100 + i}, colour as per approved sample, supplied with manufacturer test '
                    'certificate and one year replacement warranty against manufacturing defects'
                : null,
            discount: item.discount,
            discountIsPercent: true,
            metadata: item.metadata,
          );
        }(),
    ]
    ..notes = [
      '1. Goods once sold will not be taken back or exchanged.',
      '2. Payment is due within 15 days from the date of invoice. Interest at 18% per annum is charged on delayed payments.',
      '3. Our responsibility ceases once the goods leave our premises.',
      '4. Shortage or damage must be reported in writing within 24 hours of delivery.',
      '5. Warranty is as per the manufacturer terms and does not cover misuse or wrong installation.',
      '6. Cheques are subject to realisation. Bounced cheques attract a charge of Rs 500.',
      '7. Unloading at site is to be arranged by the buyer.',
      '8. All disputes are subject to Kochi jurisdiction only.',
    ].join('\n');
  return invoice;
}

/// Counts PDF text-showing operators; a blank page has none.
int _textOperatorCount(pw.Document document) {
  var count = 0;
  for (final page in document.document.pdfPageList.pages) {
    for (final content in page.contents) {
      if (content is PdfObjectStream) {
        count += RegExp(r'\]TJ')
            .allMatches(String.fromCharCodes(content.buf.output()))
            .length;
      }
    }
  }
  return count;
}

/// Newest `sample_layouts/templates/<id>/vN.json` per marketplace template
/// (local only, gitignored) — empty when the folder isn't there.
Map<String, File> _latestMarketplaceLayouts() {
  final dir = Directory('sample_layouts/templates');
  if (!dir.existsSync()) return const {};
  final latest = <String, (int, File)>{};
  for (final folder in dir.listSync().whereType<Directory>()) {
    for (final f in folder.listSync().whereType<File>()) {
      final m = RegExp(r'^v(\d+)\.json$').firstMatch(f.uri.pathSegments.last);
      if (m == null) continue;
      final id = folder.uri.pathSegments.where((p) => p.isNotEmpty).last;
      final v = int.parse(m.group(1)!);
      if (v > (latest[id]?.$1 ?? 0)) latest[id] = (v, f);
    }
  }
  return {
    for (final e in latest.entries) '${e.key}-v${e.value.$1}': e.value.$2,
  };
}

// A real scannable QR as PNG, like a user's uploaded PayPal/bank QR.
String _qrPngBase64(String data) {
  final qr = QrImage(QrCode.fromData(
      data: data, errorCorrectLevel: QrErrorCorrectLevel.M));
  const scale = 8, quiet = 4;
  final n = qr.moduleCount;
  final image = img.Image(width: (n + quiet * 2) * scale, height: (n + quiet * 2) * scale);
  img.fill(image, color: img.ColorRgb8(255, 255, 255));
  for (var r = 0; r < n; r++) {
    for (var c = 0; c < n; c++) {
      if (qr.isDark(r, c)) {
        img.fillRect(image,
            x1: (c + quiet) * scale, y1: (r + quiet) * scale,
            x2: (c + quiet + 1) * scale - 1, y2: (r + quiet + 1) * scale - 1,
            color: img.ColorRgb8(0, 0, 0));
      }
    }
  }
  return base64Encode(img.encodePng(image));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Uploaded payment QR (Company Info source = image) replaces the UPI QR in
  // every template that has a payment box. Rendered to output/payment_qr/.
  for (final (template, pageSize) in [
    for (final t in InvoiceTemplate.values)
      for (final p in PageSize.values)
        if (t != InvoiceTemplate.thermal && t.supportsPageSize(p)) (t, p),
  ]) {
    test('${template.name} ${pageSize.name} renders the uploaded payment QR',
        () async {
      final settings = _settings(
        template: template,
        pageSize: pageSize,
        pdfTheme: await TestPdfFontService.loadTheme(),
        logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
        watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
        signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
        paymentQrEntries: [
          PaymentQrEntry(
              id: 'q1',
              label: 'Pay via PayPal',
              imageBase64: _qrPngBase64('https://paypal.me/example/100')),
        ],
      );
      final invoice = _sampleInvoice()..paymentQrId = 'q1';
      final pdf = PDFService.generateInvoicePDFWithSettings(invoice, settings);
      final out = File(
          'output/payment_qr/${template.name}_${pageSize.name}.pdf');
      await out.parent.create(recursive: true);
      await out.writeAsBytes(await pdf.save());
    });
  }

  // Delivery note (DeliveryNotePlan.md Phase 7): same templates, with
  // title, but no UPI / QR / bank box even with those settings on. Rendered
  // to output/delivery_note/ (pdftotext-check: no bank or UPI text).
  for (final template in InvoiceTemplate.values) {
    final pageSize =
        template == InvoiceTemplate.thermal ? PageSize.thermal80 : PageSize.a4;
    test('${template.name} renders a delivery note without payment details',
        () async {
      final settings = _settings(
        template: template,
        pageSize: pageSize,
        pdfTheme: await TestPdfFontService.loadTheme(),
        logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
        watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
        signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
      );
      final invoice = _sampleInvoice()
        ..type = 'Delivery Note'
        ..invoiceTitle = 'Delivery Challan'
        ..originalInvoiceNumber = 'INV-0042'
        ..payments = [];
      final pdf = PDFService.generateInvoicePDFWithSettings(invoice, settings);
      final out = File('output/delivery_note/${template.name}.pdf');
      await out.parent.create(recursive: true);
      await out.writeAsBytes(await pdf.save());
    });
  }

  // Simple challan layout (Phase 7b): with values (taxable value, tax,
  // total — GST Rule 55) or without prices; thermal keeps its own template,
  // prices hidden only in the no-price layout. Rendered to
  // output/delivery_note_simple/ (pdftotext-check).
  for (final (template, pageSize, hidePrices) in [
    (InvoiceTemplate.classic, PageSize.a4, false),
    (InvoiceTemplate.modern, PageSize.a5, false),
    (InvoiceTemplate.compact, PageSize.a6, false),
    (InvoiceTemplate.classic, PageSize.a4, true),
    (InvoiceTemplate.compact, PageSize.a6, true),
    (InvoiceTemplate.thermal, PageSize.thermal80, true),
    (InvoiceTemplate.thermal, PageSize.thermal58, true),
  ]) {
    final name = '${pageSize.name}${hidePrices ? '_no_prices' : ''}';
    test('$name renders the simple delivery challan', () async {
      final settings = _settings(
        template: template,
        pageSize: pageSize,
        pdfTheme: await TestPdfFontService.loadTheme(),
        logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
        watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
        signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
        deliveryNoteSimpleChallan: true,
        deliveryNoteHidePrices: hidePrices,
      );
      final invoice = _sampleInvoice()
        ..type = 'Delivery Note'
        ..invoiceTitle = 'Delivery Challan'
        ..originalInvoiceNumber = '00000042'
        ..originalInvoiceDate = DateTime(2026, 7, 17)
        ..payments = [];
      final pdf = PDFService.generateInvoicePDFWithSettings(invoice, settings);
      final out = File('output/delivery_note_simple/$name.pdf');
      await out.parent.create(recursive: true);
      await out.writeAsBytes(await pdf.save());
    });
  }
  test('simple delivery challan, worst case (ship-to, units, custom fields)',
      () async {
    final settings = _settings(
      template: InvoiceTemplate.classic,
      pageSize: PageSize.a4,
      pdfTheme: await TestPdfFontService.loadTheme(),
      logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
      watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
      signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
      customerFields: _worstCustomerFields,
      deliveryNoteSimpleChallan: true,
    );
    final invoice = _worstCaseInvoice()
      ..type = 'Delivery Note'
      ..invoiceTitle = 'Delivery Challan'
      ..originalInvoiceNumber = '00000042'
      ..originalInvoiceDate = DateTime(2026, 7, 17)
      ..payments = [];
    final pdf = PDFService.generateInvoicePDFWithSettings(invoice, settings);
    final out = File('output/delivery_note_simple/worst_a4.pdf');
    await out.parent.create(recursive: true);
    await out.writeAsBytes(await pdf.save());
  });

  // Number format setting: lakh-grouped large amounts must fit the narrow
  // layouts (Grid A6, Thermal 58mm) as well as A4. Rendered for a visual
  // check in output/amount_separator/.
  for (final (template, pageSize) in [
    (InvoiceTemplate.classic, PageSize.a4),
    (InvoiceTemplate.gridClassic, PageSize.a6),
    (InvoiceTemplate.thermal, PageSize.thermal58),
  ]) {
    test('${template.name} ${pageSize.name} renders Indian-grouped amounts',
        () async {
      AmountFormat.style = AmountSeparator.indian;
      addTearDown(() => AmountFormat.style = AmountSeparator.none);
      final settings = _settings(
        template: template,
        pageSize: pageSize,
        pdfTheme: await TestPdfFontService.loadTheme(),
        logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
        watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
        signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
      );
      final invoice = _sampleInvoice()
        ..items = [
          InvoiceItem(
              product: Product(
                  id: 'big',
                  name: 'STEEL TMT BAR',
                  description: '',
                  price: 123456.78,
                  stock: 10,
                  hsncode: '7214',
                  tax_rate: 18),
              quantity: 10),
        ];
      final pdf = PDFService.generateInvoicePDFWithSettings(invoice, settings,
          previousBalanceDue: 98765.43);
      final out = File(
          'output/amount_separator/${template.name}_${pageSize.name}.pdf');
      await out.parent.create(recursive: true);
      await out.writeAsBytes(await pdf.save());
    });
  }
  for (final template in InvoiceTemplate.values) {
    for (final logoVariant in _logoVariants.entries) {
      test(
          '${template.name} template renders with ${logoVariant.key} logo via the real PDFService dispatcher',
          () async {
        final pageSize = _pageSizeFor(template);
        final pdfTheme = await TestPdfFontService.loadTheme();
        final watermarkBytes =
            await File('assets/images/watermark.png').readAsBytes();
        final logoBytes = await File(logoVariant.value).readAsBytes();
        final signatureBytes =
            await File('assets/images/sig.jpeg').readAsBytes();
        final settings = _settings(
          template: template,
          pageSize: pageSize,
          pdfTheme: pdfTheme,
          logoBytes: logoBytes,
          watermarkBytes: watermarkBytes,
          signatureBytes: signatureBytes,
        );

        final pdf = PDFService.generateInvoicePDFWithSettings(
          _sampleInvoice(),
          settings,
          previousBalanceDue: 50.0,
        );
        final bytes = await pdf.save();
        expect(bytes, isNotEmpty);
        final outputPath =
            'output/all_pdfs_test/invoiso_${template.displayName}_${logoVariant.key}.pdf';
        final outputFile = File(outputPath);
        await outputFile.parent.create(recursive: true);
        await outputFile.writeAsBytes(await pdf.save());
      });
    }
  }

  // PDF text size option: every non-thermal template, at every page size /
  // orientation it supports, must still render at every text size
  // multiplier (medium = baseline). Outputs land in
  // output/pdf_font_size_test/ for eyeballing.
  const fontSizePageSizes = {
    InvoiceTemplate.classic: [PageSize.a4],
    InvoiceTemplate.modern: [PageSize.a4],
    InvoiceTemplate.minimal: [PageSize.a4],
    InvoiceTemplate.executive: [PageSize.a4],
    InvoiceTemplate.gridClassic: [PageSize.a4, PageSize.a5, PageSize.a6],
    InvoiceTemplate.compact: [PageSize.a6],
  };
  for (final entry in fontSizePageSizes.entries) {
    for (final pageSize in entry.value) {
      for (final landscape in [false, if (entry.key == InvoiceTemplate.gridClassic) true]) {
        // null = sections follow overall; 'mixed' = overall Small, every
        // section Extra Large (section sizes replace the overall size).
        for (final (size, sectionSize) in [
          for (final s in PdfFontSize.values) (s, null),
          (PdfFontSize.small, PdfFontSize.xlarge),
        ]) {
          final orientation = landscape ? 'landscape' : 'portrait';
          final label = sectionSize == null ? size.key : 'mixed';
          test(
              '${entry.key.name} ${pageSize.key} $orientation renders at $label text size',
              () async {
            final settings = _settings(
              template: entry.key,
              pageSize: pageSize,
              pdfTheme: await TestPdfFontService.loadTheme(),
              logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
              watermarkBytes:
                  await File('assets/images/watermark.png').readAsBytes(),
              signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
              landscape: landscape,
              fontSizeScale: size.scale,
              sectionScale: sectionSize?.scale,
            );
            final pdf = PDFService.generateInvoicePDFWithSettings(
              _sampleInvoice(),
              settings,
              previousBalanceDue: 50.0,
            );
            final bytes = await pdf.save();
            expect(bytes, isNotEmpty);
            final outputFile = File(
                'output/pdf_font_size_test/${entry.key.name}_${pageSize.key}_${orientation}_$label.pdf');
            await outputFile.parent.create(recursive: true);
            await outputFile.writeAsBytes(bytes);
          });
        }
      }
    }
  }

  // Declined (voided) invoice: every template renders with the DECLINED mark.
  for (final template in InvoiceTemplate.values) {
    test('${template.name} renders a declined invoice', () async {
      final settings = _settings(
        template: template,
        pageSize: _pageSizeFor(template),
        pdfTheme: await TestPdfFontService.loadTheme(),
        logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
        watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
        signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
      );
      final pdf = PDFService.generateInvoicePDFWithSettings(
        _sampleInvoice()..status = 'declined',
        settings,
        previousBalanceDue: 50.0,
      );
      final bytes = await pdf.save();
      expect(bytes, isNotEmpty);
      final outputFile =
          File('output/pdf_declined_test/${template.name}_declined.pdf');
      await outputFile.parent.create(recursive: true);
      await outputFile.writeAsBytes(bytes);
    });
  }

  // Other registrations (CIN, D.L. No. ...): 4 rows under the tax IDs on
  // every template, invoice and challan. Rendered to output/company_registrations/
  // for a pdftotext check.
  const registrations = [
    CompanyRegistration(label: 'CIN', value: 'U12345KL2020PTC000001'),
    CompanyRegistration(label: 'D.L. No.', value: '20B-KL-1 / 21B-KL-2'),
    CompanyRegistration(label: 'Udyam No.', value: 'UDYAM-KL-01-0000001'),
    CompanyRegistration(label: 'IEC', value: '0123456789'),
  ];
  for (final (template, challan) in [
    for (final t in InvoiceTemplate.values) (t, false),
    (InvoiceTemplate.classic, true),
  ]) {
    final name = challan ? 'challan' : template.name;
    test('$name prints other registrations', () async {
      final settings = _settings(
        template: template,
        pageSize: _pageSizeFor(template),
        pdfTheme: await TestPdfFontService.loadTheme(),
        logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
        watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
        signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
        deliveryNoteSimpleChallan: challan,
        companyRegistrations: registrations,
      );
      final invoice = _sampleInvoice();
      if (challan) invoice.type = 'Delivery Note';
      final pdf = PDFService.generateInvoicePDFWithSettings(invoice, settings);
      final out = File('output/company_registrations/$name.pdf');
      await out.parent.create(recursive: true);
      await out.writeAsBytes(await pdf.save());
    });
  }
  // Store templates (local only): no registrations block yet → address line.
  for (final MapEntry(key: name, value: file)
      in _latestMarketplaceLayouts().entries) {
    test('$name prints other registrations', () async {
      final settings = _settings(
        template: InvoiceTemplate.classic,
        pageSize: PageSize.a4,
        pdfTheme: await TestPdfFontService.loadTheme(),
        logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
        watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
        signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
        companyRegistrations: registrations,
        blockLayout:
            jsonDecode(await file.readAsString()) as Map<String, dynamic>,
      );
      final pdf =
          PDFService.generateInvoicePDFWithSettings(_sampleInvoice(), settings);
      final out = File('output/company_registrations/store_$name.pdf');
      await out.parent.create(recursive: true);
      await out.writeAsBytes(await pdf.save());
    });
  }

  // PDF Settings → Orientation: every template but Compact (A6) / thermal
  // prints on a turned page; the A4 product columns stay.
  for (final template in InvoiceTemplate.values) {
    test('${template.name} landscape setting', () async {
      final settings = _settings(
        template: template,
        pageSize: _pageSizeFor(template),
        pdfTheme: await TestPdfFontService.loadTheme(),
        logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
        watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
        signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
        landscape: true,
      );
      final pdf =
          PDFService.generateInvoicePDFWithSettings(_sampleInvoice(), settings);
      expect(await pdf.save(), isNotEmpty);
      final format = pdf.document.pdfPageList.pages.first.pageFormat;
      expect(format.width > format.height, template.supportsLandscape);
    });
  }

  // Customer photos: Attachments section after the invoice, grid and list,
  // on every page size each template supports. Thermal never prints them.
  // Rendered for a visual check in output/attachments/.
  group('attachments pages', () {
    late List<PdfAttachmentImage> photos;
    setUpAll(() async {
      final imgs = [
        await File('assets/images/demo_logo.png').readAsBytes(),
        await File('assets/images/watermark.png').readAsBytes(),
        await File('assets/images/sig.jpeg').readAsBytes(),
      ];
      photos = [
        for (var i = 0; i < 7; i++)
          (
            bytes: imgs[i % 3],
            caption: i == 1
                ? 'Before repair\nWall cracked near the window, two coats needed'
                : (i.isEven ? 'Photo ${i + 1}' : null),
          ),
      ];
    });

    int pages(pw.Document d) => d.document.pdfPageList.pages.length;

    for (final template in InvoiceTemplate.values) {
      final sizes = template == InvoiceTemplate.thermal
          ? [_pageSizeFor(template)]
          : PageSize.values.where(template.supportsPageSize);
      for (final pageSize in sizes) {
        for (final asList in [false, true]) {
          final layout = asList ? 'list' : 'grid';
          test('${template.name} ${pageSize.name} $layout', () async {
            final settings = _settings(
              template: template,
              pageSize: pageSize,
              pdfTheme: await TestPdfFontService.loadTheme(),
              logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
              watermarkBytes:
                  await File('assets/images/watermark.png').readAsBytes(),
              signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
              attachmentsAsList: asList,
            );
            final without = PDFService.generateInvoicePDFWithSettings(
                _sampleInvoice(), settings);
            final withPhotos = PDFService.generateInvoicePDFWithSettings(
                _sampleInvoice()..pdfAttachments = photos, settings);
            final bytes = await withPhotos.save();
            if (template == InvoiceTemplate.thermal) {
              expect(pages(withPhotos), pages(without));
            } else {
              // 7 photos never fit in what's left of the last invoice page.
              expect(pages(withPhotos), greaterThan(pages(without)));
            }
            final out = File(
                'output/attachments/${template.name}_${pageSize.name}_$layout.pdf');
            await out.parent.create(recursive: true);
            await out.writeAsBytes(bytes);
          });
        }
      }
    }

    // A short invoice keeps its photos on page 1 instead of wasting it.
    // (Minimal's taller footer leaves less than one photo row, so its
    // photos rightly start on page 2 — not checked here.)
    for (final template in [
      InvoiceTemplate.classic,
      InvoiceTemplate.modern,
      InvoiceTemplate.executive,
      InvoiceTemplate.gridClassic,
    ]) {
      test('${template.name} a4: 1 item + 2 photos stay on page 1', () async {
        final settings = _settings(
          template: template,
          pageSize: PageSize.a4,
          pdfTheme: await TestPdfFontService.loadTheme(),
          logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
          watermarkBytes:
              await File('assets/images/watermark.png').readAsBytes(),
          signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
        );
        final invoice = _sampleInvoice()
          ..items = [_sampleInvoice().items.first]
          ..pdfAttachments = photos.take(2).toList();
        final pdf = PDFService.generateInvoicePDFWithSettings(invoice, settings);
        final bytes = await pdf.save();
        expect(pages(pdf), 1);
        final out = File('output/attachments/${template.name}_a4_short.pdf');
        await out.parent.create(recursive: true);
        await out.writeAsBytes(bytes);
      });
    }
  });
  // Notes too tall for the box beside the totals go to their own page(s) at
  // the end; notes that fit stay in the box (Issues.md #94).
  for (final (template, pageSize, landscape, scale) in [
    (InvoiceTemplate.classic, PageSize.a4, true, 1.4),
    (InvoiceTemplate.modern, PageSize.a4, true, 1.4),
    (InvoiceTemplate.minimal, PageSize.a4, true, 1.4),
    (InvoiceTemplate.executive, PageSize.a4, true, 1.4),
    (InvoiceTemplate.gridClassic, PageSize.a4, true, 1.4),
    (InvoiceTemplate.gridClassic, PageSize.a5, true, 1.0),
    (InvoiceTemplate.gridClassic, PageSize.a6, true, 1.0),
  ]) {
    test('${template.name} ${pageSize.name} prints long notes on their own page',
        () async {
      final settings = _settings(
        template: template,
        pageSize: pageSize,
        landscape: landscape,
        fontSizeScale: scale,
        pdfTheme: await TestPdfFontService.loadTheme(),
        logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
        watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
        signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
      );
      int pages(String notes) {
        final invoice = _sampleInvoice()..notes = notes;
        final pdf = PDFService.generateInvoicePDFWithSettings(invoice, settings);
        expect(invoice.notes, notes); // put back after the PDF is built
        return pdf.document.pdfPageList.pages.length;
      }

      // 40 lines: under the 1000-character limit, too tall for the box.
      final long = List.generate(40, (i) => '${i + 1}. Short term line').join('\n');
      final pointer = pages('See "Notes" at the end of this document');
      expect(pages(long), greaterThan(pointer));
      expect(pages('Goods once sold will not be taken back.'), pointer);
    });
  }

  // Worst case: every template (built-in at each page size it supports, and
  // the newest JSON of every marketplace template) with all optional data on.
  // PDFs land in output/worst_case/ to eyeball clipped/overlapping text, which
  // can't be asserted here. Fails when a marketplace layout can't render (the
  // app silently falls back to the built-in template), draws a blank page, or
  // an A4 invoice needs more than 3 pages.
  group('worst case', () {
    Future<void> render(String name, PdfGenerationSettings settings,
        {required bool a4, Invoice? invoice}) async {
      final failures = <String>[];
      final original = debugPrint;
      debugPrint = (String? message, {int? wrapWidth}) {
        if (message != null && message.contains('Custom layout failed')) {
          failures.add(message);
        }
        original(message, wrapWidth: wrapWidth);
      };
      addTearDown(() => debugPrint = original);

      final pdf = PDFService.generateInvoicePDFWithSettings(
          invoice ?? _worstCaseInvoice(), settings,
          previousBalanceDue: 1250);
      final bytes = await pdf.save();
      final out = File('output/worst_case/$name.pdf');
      await out.parent.create(recursive: true);
      await out.writeAsBytes(bytes);

      final pages = pdf.document.pdfPageList.pages.length;
      printOnFailure('$name: $pages page(s) → ${out.path}');
      expect(failures, isEmpty,
          reason: '$name could not render and fell back to the built-in template');
      expect(_textOperatorCount(pdf), greaterThan(0), reason: '$name is blank');
      if (a4) expect(pages, lessThanOrEqualTo(3), reason: '$name: $pages A4 pages');
    }

    Future<PdfGenerationSettings> worstSettings(InvoiceTemplate template,
            PageSize pageSize, {Map<String, dynamic>? blockLayout, CompanyInfo? company}) async =>
        _settings(
          template: template,
          pageSize: pageSize,
          pdfTheme: await TestPdfFontService.loadTheme(),
          logoBytes: await File('assets/images/demo_logo.png').readAsBytes(),
          watermarkBytes: await File('assets/images/watermark.png').readAsBytes(),
          signatureBytes: await File('assets/images/sig.jpeg').readAsBytes(),
          company: company ?? _worstCompany,
          customerFields: _worstCustomerFields,
          metadataColumns: _worstMetadataColumns,
          showRoundOff: true,
          blockLayout: blockLayout,
          pdfMonoTheme: blockLayout?['font'] == 'mono'
              ? await TestPdfFontService.loadMonoTheme()
              : null,
        );

    for (final template in InvoiceTemplate.values) {
      for (final pageSize in PageSize.values.where(template.supportsPageSize)) {
        final name = 'builtin_${template.name}_${pageSize.name}';
        test(name, () async {
          await render(name, await worstSettings(template, pageSize),
              a4: pageSize == PageSize.a4);
        });
      }
    }

    final layouts = _latestMarketplaceLayouts();
    if (layouts.isEmpty) {
      test('marketplace templates', () {},
          skip: 'sample_layouts/templates not found (local only)');
    }
    for (final MapEntry(key: name, value: file) in layouts.entries) {
      test(name, () async {
        final layout =
            jsonDecode(await file.readAsString()) as Map<String, dynamic>;
        await render(name,
            await worstSettings(InvoiceTemplate.classic, PageSize.a4,
                blockLayout: layout),
            a4: true);
      });

      // A5 layout inside the same template: worst case + long format.
      final a5 = ActiveTemplatePack(
          name, jsonDecode(file.readAsStringSync()) as Map<String, dynamic>, null);
      if (!a5.pageSizes.contains(PageSize.a5)) continue;
      for (final long in [false, true]) {
        final a5Name = '${name}_a5${long ? '_long' : ''}';
        test(a5Name, () async {
          if (long) AmountFormat.style = AmountSeparator.indian;
          addTearDown(() => AmountFormat.style = AmountSeparator.none);
          await render(a5Name,
              await worstSettings(InvoiceTemplate.classic, PageSize.a4,
                  blockLayout: a5.layoutFor(PageSize.a5.key),
                  company: long ? _longCompany : null),
              a4: false,
              invoice: long ? _longInvoice() : null);
        });
      }
    }
  });
}
