// H3 (fix/gst-invoice-discount): an invoice-level discount reduces the
// TAXABLE VALUE first; GST is then charged on the discounted base.
//
// Cases A–E are ported from the Leg C probe (test/h3_discount_check_test.dart
// in the audit build-copy): A–C fail on the pre-fix code (tax stays on the
// full subtotal, flat discounts don't change the total at all) and D–E are
// controls that pass either way.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:invoiso/common/common.dart';
import 'package:invoiso/domain/invoice_totals_calculator.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/gstr1_report.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/services/gst/gstr1_builder.dart';
import 'package:invoiso/services/pdf/pdf_template_gridclassic.dart';
import 'package:invoiso/services/pdf/pdf_widgets.dart';

Product _product(double price, double rate,
        {bool incl = false, String hsn = '8471'}) =>
    Product(
      id: 'p$price-$rate',
      name: 'Item $rate',
      description: '',
      price: price,
      stock: 0,
      hsncode: hsn,
      tax_rate: rate,
      priceIncludesTax: incl,
    );

InvoiceLineAmount _line(double price, double rate,
        {double quantity = 1, bool incl = false}) =>
    InvoiceTotalsCalculator.line(
      price: price,
      quantity: quantity,
      discount: 0,
      discountPerUnit: false,
      taxRatePercent: rate,
      priceIncludesTax: incl,
      taxMode: TaxMode.perItem,
    );

InvoiceTotals _totals(
  List<InvoiceLineAmount> lines, {
  TaxMode taxMode = TaxMode.perItem,
  double globalTaxRate = 0,
  Iterable<AdditionalCost> additionalCosts = const [],
  InvoiceDiscountType type = InvoiceDiscountType.percent,
  double value = 0,
}) =>
    InvoiceTotalsCalculator.totals(
      lines: lines,
      taxMode: taxMode,
      globalTaxRate: globalTaxRate,
      invoiceDiscountType: type,
      invoiceDiscountValue: value,
      additionalCosts: additionalCosts,
    );

Invoice _invoiceA({
  InvoiceDiscountType type = InvoiceDiscountType.percent,
  double value = 10,
  TaxMode taxMode = TaxMode.perItem,
  double taxRate = 0,
  List<InvoiceItem>? items,
}) =>
    Invoice(
      id: 'inv-a',
      invoiceNumber: '1',
      customer: Customer(
          id: 'c1',
          name: 'Cust',
          email: '',
          phone: '',
          address: '',
          gstin: '33PQRST6789L1ZQ'),
      items: items ??
          [InvoiceItem(product: _product(1000, 18), quantity: 1)],
      date: DateTime(2026, 11, 5),
      type: 'Invoice',
      taxMode: taxMode,
      taxRate: taxRate,
      placeOfSupply: '33',
      invoiceDiscountType: type,
      invoiceDiscountValue: value,
    );

void main() {
  // ── Probe cases A–E (ported verbatim from the Leg C probe) ──

  test('H3-A: 10% invoice discount, 1x1000 @18% — GST must be on Rs 900', () {
    final t = _totals([_line(1000, 18)], value: 10);
    expect(t.subtotal, closeTo(900, 0.001));
    expect(t.tax, closeTo(162, 0.001));
    expect(t.invoiceDiscountAmount, closeTo(100, 0.001));
    expect(t.total, closeTo(1062, 0.001));
  });

  test('H3-B: 10% invoice discount, mixed 12%/18% rates — GST must be 270',
      () {
    final t = _totals([_line(500, 12, quantity: 2), _line(1000, 18)],
        value: 10);
    expect(t.subtotal, closeTo(1800, 0.001));
    expect(t.tax, closeTo(270, 0.001));
    expect(t.invoiceDiscountAmount, closeTo(200, 0.001));
    expect(t.total, closeTo(2070, 0.001));
  });

  test(
      'H3-C: flat Rs 118 invoice discount on 1x1000 @18% — total must be 1040.76',
      () {
    final t = _totals([_line(1000, 18)],
        type: InvoiceDiscountType.amount, value: 118);
    expect(t.subtotal, closeTo(882, 0.001));
    expect(t.tax, closeTo(158.76, 0.001));
    expect(t.invoiceDiscountAmount, closeTo(118, 0.001));
    expect(t.total, closeTo(1040.76, 0.001));
  });

  test('H3-D (control): no discount — 1x1000 @18% is 1000 / 180 / 1180', () {
    final t = _totals([_line(1000, 18)]);
    expect(t.subtotal, closeTo(1000, 0.001));
    expect(t.tax, closeTo(180, 0.001));
    expect(t.total, closeTo(1180, 0.001));
  });

  test('H3-E (control): line-level 10% discount IS correct — tax 162 on 900',
      () {
    final l = InvoiceTotalsCalculator.line(
      price: 1000,
      quantity: 1,
      discount: 10,
      discountPerUnit: false,
      discountIsPercent: true,
      taxRatePercent: 18,
      priceIncludesTax: false,
      taxMode: TaxMode.perItem,
    );
    expect(l.lineTotal, closeTo(900, 0.001));
    expect(l.itemTax, closeTo(162, 0.001));
  });

  // ── Tax modes ──

  test('global mode: 10% off 1x1000 @18% global — tax on the discounted base',
      () {
    final t = _totals([_line(1000, 18)],
        taxMode: TaxMode.global, globalTaxRate: 0.18, value: 10);
    expect(t.subtotal, closeTo(900, 0.001));
    expect(t.tax, closeTo(162, 0.001));
    expect(t.invoiceDiscountAmount, closeTo(100, 0.001));
    expect(t.total, closeTo(1062, 0.001));
  });

  test('no-tax mode: 10% off still reduces the subtotal, with no tax effect',
      () {
    final t = _totals([_line(1000, 0)],
        taxMode: TaxMode.none, value: 10);
    expect(t.subtotal, closeTo(900, 0.001));
    expect(t.tax, closeTo(0, 0.001));
    expect(t.invoiceDiscountAmount, closeTo(100, 0.001));
    expect(t.total, closeTo(900, 0.001));
  });

  // ── Allocation ──

  test('flat discount allocates pro-rata across lines', () {
    final t = _totals([_line(1000, 18), _line(3000, 12)],
        type: InvoiceDiscountType.amount, value: 100);
    // Shares 25 / 75 → bases 975 / 2925; tax 175.50 + 351 = 526.50.
    expect(t.subtotal, closeTo(3900, 0.001));
    expect(t.tax, closeTo(526.5, 0.001));
    expect(t.invoiceDiscountAmount, closeTo(100, 0.001));
    expect(t.total, closeTo(4426.5, 0.001));
  });

  test('zero-rate lines still absorb their share of the discount', () {
    final t = _totals([_line(1000, 18), _line(1000, 0)], value: 10);
    expect(t.subtotal, closeTo(1800, 0.001));
    expect(t.tax, closeTo(162, 0.001));
    expect(t.invoiceDiscountAmount, closeTo(200, 0.001));
    expect(t.total, closeTo(1962, 0.001));
  });

  test('tax-inclusive price: discount allocates on the backed-out base', () {
    // 1180 inclusive @18% backs out to a 1000 base; 10% off → 900 / 162.
    final t = _totals([_line(1180, 18, incl: true)], value: 10);
    expect(t.subtotal, closeTo(900, 0.001));
    expect(t.tax, closeTo(162, 0.001));
    expect(t.invoiceDiscountAmount, closeTo(100, 0.001));
    expect(t.total, closeTo(1062, 0.001));
  });

  test('discount larger than the subtotal clamps; total never goes negative',
      () {
    final flat = _totals([_line(1000, 18)],
        type: InvoiceDiscountType.amount, value: 1500);
    expect(flat.subtotal, closeTo(0, 0.001));
    expect(flat.tax, closeTo(0, 0.001));
    expect(flat.invoiceDiscountAmount, closeTo(1000, 0.001));
    expect(flat.total, closeTo(0, 0.001));

    final percent = _totals([_line(1000, 18)], value: 150);
    expect(percent.subtotal, closeTo(0, 0.001));
    expect(percent.tax, closeTo(0, 0.001));
    expect(percent.invoiceDiscountAmount, closeTo(1000, 0.001));
    expect(percent.total, closeTo(0, 0.001));
  });

  test('additional costs are NOT discounted (item lines only)', () {
    final t = _totals([_line(1000, 18)],
        additionalCosts: const [
          AdditionalCost(label: 'Shipping', amount: 50),
          AdditionalCost(label: 'Packing', amount: 100, taxable: true, taxRate: 18),
        ],
        value: 10);
    expect(t.subtotal, closeTo(900, 0.001));
    expect(t.tax, closeTo(180, 0.001)); // 162 items + 18 packing
    expect(t.chargesTax, closeTo(18, 0.001));
    expect(t.taxableChargesTotal, closeTo(100, 0.001));
    expect(t.additionalCostsTotal, closeTo(150, 0.001));
    expect(t.invoiceDiscountAmount, closeTo(100, 0.001));
    expect(t.total, closeTo(1230, 0.001)); // 900 + 180 + 150
  });

  // ── Invoice model: one recomputed totals, discounted line amounts ──

  test('Invoice getters come from the one discounted totals (case A)', () {
    final inv = _invoiceA();
    expect(inv.subtotal, closeTo(900, 0.001));
    expect(inv.tax, closeTo(162, 0.001));
    expect(inv.invoiceDiscountAmount, closeTo(100, 0.001));
    expect(inv.total, closeTo(1062, 0.001));
    expect(inv.grossSubtotal, closeTo(1000, 0.001));
    expect(inv.taxableDiscount, closeTo(0, 0.001));
    expect(inv.lineAmounts, hasLength(1));
    expect(inv.lineAmounts.single.lineTotal, closeTo(900, 0.001));
    expect(inv.lineAmounts.single.itemTax, closeTo(162, 0.001));
  });

  test('Invoice with line discount AND invoice discount reconciles', () {
    final inv = _invoiceA(items: [
      InvoiceItem(
        product: _product(1000, 18),
        quantity: 1,
        discount: 10,
        discountIsPercent: true,
      ),
    ]);
    // Line 10% → 900; invoice 10% of 900 → 810; tax 145.80; total 955.80.
    expect(inv.grossSubtotal, closeTo(1000, 0.001));
    expect(inv.subtotal, closeTo(810, 0.001));
    expect(inv.taxableDiscount, closeTo(100, 0.001));
    expect(inv.invoiceDiscountAmount, closeTo(90, 0.001));
    expect(inv.tax, closeTo(145.8, 0.001));
    expect(inv.total, closeTo(955.8, 0.001));
    // Printed rows reconcile: gross − line discount − extra discount + tax.
    expect(
        inv.grossSubtotal -
            inv.taxableDiscount -
            inv.invoiceDiscountAmount +
            inv.tax,
        closeTo(inv.total, 0.001));
  });

  // ── GSTR-1: discounted invoice reconciles, no discount warning ──

  test('GSTR-1: discounted invoice registers taxable 900 / tax 162 / total 1062',
      () {
    final inv = _invoiceA();
    final r = Gstr1Builder.build(Gstr1Input(
      companyGstin: '33ABCDE1234F1Z5',
      documents: [inv],
      numberOf: (i) => 'INV-${i.id}',
    ));
    expect(r.register, hasLength(1));
    final row = r.register.single;
    expect(row.taxable, closeTo(900, 0.001));
    expect(row.tax, closeTo(162, 0.001));
    expect(row.total, closeTo(1062, 0.001));
    expect(r.b2b, hasLength(1));
    expect(r.b2b.single.value, closeTo(1062, 0.001));
    expect(r.b2b.single.taxable, closeTo(900, 0.001));
    expect(r.b2b.single.rate, closeTo(18, 0.001));
    expect(
        r.warnings.where((w) => w.kind == Gstr1IssueKind.invoiceDiscount),
        isEmpty);
  });

  // ── PDF: the printed totals show the discounted tax and total ──

  test('PDF totals print tax 162 / total 1062 for case A (both templates)',
      () async {
    final inv = _invoiceA();
    final company = CompanyInfo(
      name: 'Test Co',
      address: 'Test Street',
      phone: '9876543210',
      email: '',
      website: '',
      gstin: '33ABCDE1234F1Z5',
    );

    final doc = pw.Document();
    doc.addPage(buildGridClassicTemplate(inv, company, 'Rs.', ''));
    final gridText = await _pdfText(await doc.save());

    final doc2 = pw.Document();
    doc2.addPage(pw.Page(
        build: (_) => buildEnhancedTotals(
            inv, PdfColors.grey200, PdfColors.black, PdfColors.black, 'Rs.')));
    final classicText = await _pdfText(await doc2.save());

    for (final text in [gridText, classicText]) {
      // Printed rows: Subtotal 1000.00 (gross — the discount is shown on its
      // own row), GST 162.00 on the discounted base, Extra Discount 100.00,
      // Total 1062.00. The discounted subtotal 900.00 is implicit
      // (1000 − 100); it is asserted directly by the calculator/model tests.
      expect(text, contains('1000.00'));
      expect(text, contains('162.00')); // GST on the discounted base
      expect(text, contains('1062.00')); // total
      // The label is printed word-by-word (the PDF writer emits one Tj op
      // per word), so 'Extra Discount' never appears contiguously.
      expect(text, contains('Extra'));
      expect(text, contains('Discount'));
      expect(text, contains('100.00')); // the discount amount
      expect(text, isNot(contains('118.00'))); // the old tax-inclusive discount
    }
    // The classic totals box has no item rows, so the old overstated tax
    // must be gone entirely. The grid template's item table still shows the
    // LINE-level tax (180.00) per row — line rows are pre-invoice-discount
    // by design — while its totals block shows the discounted 162.00.
    expect(classicText, isNot(contains('180.00')));
  });
}

/// Visible text of a generated PDF: the raw bytes plus every Flate-compressed
/// content stream, zlib-inflated. The pdf package writes ASCII text as
/// literal strings under the standard fonts, so the printed amounts are
/// searchable here.
Future<String> _pdfText(Uint8List bytes) async {
  final out = StringBuffer(latin1.decode(bytes, allowInvalid: true));
  final streamRe = RegExp(r'stream\r?\n(.*?)endstream', dotAll: true);
  for (final m in streamRe.allMatches(out.toString())) {
    try {
      // The EOL before 'endstream' is PDF framing, not Flate data — strip
      // it or zlib rejects the stream.
      var data = latin1.encode(m.group(1)!);
      while (data.isNotEmpty &&
          (data.last == 0x0A || data.last == 0x0D)) {
        data = data.sublist(0, data.length - 1);
      }
      final decoded = ZLibDecoder().convert(data);
      out.write(latin1.decode(decoded, allowInvalid: true));
    } catch (_) {
      // Not a Flate stream (e.g. an image) — the raw bytes are already in.
    }
  }
  return out.toString();
}
