// L11 (fix/money-rounding): money is rounded to 2 decimals AT COMPUTATION
// TIME in InvoiceTotalsCalculator — line tax and line totals carry no
// sub-paise fractions, so the components printed on an invoice add up
// exactly to the printed total.
//
// The audit's test: sum(displayed line amounts) == displayed total.
// "Displayed line amounts" here are the per-line taxable bases (lineTotal)
// and per-line taxes (itemTax) — the components the totals block prints —
// checked against subtotal / tax / total with EXACT equality, not closeTo:
// exactness is the whole point; closeTo would pass on the buggy code too.
// Probe cases A–C are the §2 cases, now carrying the H3 fix, so the
// expected values are the GST-correct rounded ones.
import 'package:flutter_test/flutter_test.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/domain/invoice_totals_calculator.dart';
import 'package:invoiso/models/additional_cost.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';

Product _product(double price, double rate, {bool incl = false}) => Product(
      id: 'p$price-$rate',
      name: 'Item $rate',
      description: '',
      price: price,
      stock: 0,
      hsncode: '8471',
      tax_rate: rate,
      priceIncludesTax: incl,
    );

InvoiceLineAmount _line(double price, double rate,
        {double quantity = 1,
        bool incl = false,
        double discount = 0,
        bool discountIsPercent = false}) =>
    InvoiceTotalsCalculator.line(
      price: price,
      quantity: quantity,
      discount: discount,
      discountPerUnit: false,
      discountIsPercent: discountIsPercent,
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

bool _is2dp(double v) => v == (v * 100).round() / 100;

// The same 2-decimal rule, for summing *displayed* amounts: each displayed
// amount is already 2-decimal, so their sum is compared in decimal terms
// (a raw binary sum of 2-decimal doubles can carry float dust).
double _r2(double v) => (v * 100).round() / 100;

/// The audit's reconciliation, exactly: every figure is already 2-decimal,
/// the per-line bases sum exactly to the subtotal, the per-line taxes sum
/// exactly to the tax, and subtotal + tax + charges equals the total.
void _expectReconciles(List<InvoiceLineAmount> lines, InvoiceTotals t) {
  for (final l in lines) {
    expect(_is2dp(l.lineTotal), isTrue, reason: 'lineTotal ${l.lineTotal}');
    expect(_is2dp(l.grossTotal), isTrue,
        reason: 'grossTotal ${l.grossTotal}');
    expect(_is2dp(l.displayTotal), isTrue,
        reason: 'displayTotal ${l.displayTotal}');
    expect(_is2dp(l.discountTotal), isTrue,
        reason: 'discountTotal ${l.discountTotal}');
    expect(_is2dp(l.itemTax), isTrue, reason: 'itemTax ${l.itemTax}');
  }
  expect(_is2dp(t.subtotal), isTrue);
  expect(_is2dp(t.grossSubtotal), isTrue);
  expect(_is2dp(t.totalDiscount), isTrue);
  expect(_is2dp(t.tax), isTrue);
  expect(_is2dp(t.additionalCostsTotal), isTrue);
  expect(_is2dp(t.invoiceDiscountAmount), isTrue);
  expect(_is2dp(t.total), isTrue);
  expect(_r2(lines.fold(0.0, (s, l) => s + l.lineTotal)), t.subtotal);
  expect(_r2(lines.fold(0.0, (s, l) => s + l.itemTax)), t.tax);
  expect(_r2(t.subtotal + t.tax + t.additionalCostsTotal), t.total);
}

void main() {
  // ── Probe cases A–C (GST-correct rounded values, exact equality) ──

  test('L11-A: 10% invoice discount, 1x1000 @18% — 900 / 162 / 1062', () {
    final lines = [_line(1000, 18)];
    final t = _totals(lines, value: 10);
    expect(t.subtotal, 900);
    expect(t.tax, 162);
    expect(t.invoiceDiscountAmount, 100);
    expect(t.total, 1062);
    _expectReconciles(
        // lineAmounts carry the discount; recompute them the way Invoice does.
        InvoiceTotalsCalculator.applyInvoiceDiscount(
                lines: lines,
                invoiceDiscountType: InvoiceDiscountType.percent,
                invoiceDiscountValue: 10)
            .lines,
        t);
  });

  test('L11-B: 10% off mixed 12%/18% — 1800 / 270 / 2070', () {
    final lines = [_line(500, 12, quantity: 2), _line(1000, 18)];
    final t = _totals(lines, value: 10);
    expect(t.subtotal, 1800);
    expect(t.tax, 270);
    expect(t.invoiceDiscountAmount, 200);
    expect(t.total, 2070);
    _expectReconciles(
        InvoiceTotalsCalculator.applyInvoiceDiscount(
                lines: lines,
                invoiceDiscountType: InvoiceDiscountType.percent,
                invoiceDiscountValue: 10)
            .lines,
        t);
  });

  test('L11-C: flat Rs 118 off 1x1000 @18% — 882 / 158.76 / 1040.76', () {
    final lines = [_line(1000, 18)];
    final t =
        _totals(lines, type: InvoiceDiscountType.amount, value: 118);
    expect(t.subtotal, 882);
    expect(t.tax, 158.76);
    expect(t.invoiceDiscountAmount, 118);
    expect(t.total, 1040.76);
    _expectReconciles(
        InvoiceTotalsCalculator.applyInvoiceDiscount(
                lines: lines,
                invoiceDiscountType: InvoiceDiscountType.amount,
                invoiceDiscountValue: 118)
            .lines,
        t);
  });

  // ── Cases that actually carry sub-paise fractions pre-fix ──

  test('line tax rounds: 1x333.33 @18% — tax 59.9994 becomes 60.00', () {
    final l = _line(333.33, 18);
    expect(l.lineTotal, 333.33);
    // Pre-fix itemTax was 59.9994 and the total 393.3294.
    expect(l.itemTax, 60.0);
    final t = _totals([l]);
    expect(t.tax, 60.0);
    expect(t.total, 393.33);
    _expectReconciles([l], t);
  });

  test('3x99.99 @18% — line 299.97, tax 53.99, total 353.96', () {
    final l = _line(99.99, 18, quantity: 3);
    expect(l.lineTotal, 299.97);
    // Pre-fix: 299.97 * 0.18 = 53.9946, total 353.9646.
    expect(l.itemTax, 53.99);
    final t = _totals([l]);
    expect(t.subtotal, 299.97);
    expect(t.tax, 53.99);
    expect(t.total, 353.96);
    _expectReconciles([l], t);
  });

  test('line percent discount rounds: 10% off 333.33 — discount 33.33', () {
    final l = _line(333.33, 18, discount: 10, discountIsPercent: true);
    // Pre-fix discountTotal was 33.333 and displayTotal 299.997.
    expect(l.discountTotal, 33.33);
    expect(l.displayTotal, 300.0);
    expect(l.lineTotal, 300.0);
    expect(l.itemTax, 54.0);
  });

  test('tax-inclusive price backing out to a repeating decimal', () {
    // 100 @18% inclusive backs out to 100/1.18 = 84.7457…; the taxable
    // base rounds to 84.75 and the tax on that rounded base to 15.26,
    // so subtotal + tax = 100.01. The line row still shows displayTotal
    // 100.00 — displayTotal == lineTotal + itemTax cannot hold for an
    // inclusive price under independent rounding, and L11 does not pretend
    // otherwise; the printed subtotal/tax rows reconcile with the total.
    final l = _line(100, 18, incl: true);
    expect(l.displayTotal, 100.0);
    expect(l.lineTotal, 84.75);
    expect(l.itemTax, 15.26);
    final t = _totals([l]);
    expect(t.subtotal, 84.75);
    expect(t.tax, 15.26);
    expect(t.total, 100.01);
    _expectReconciles([l], t);
  });

  // ── Discount allocation stays exact at 2 decimals ──

  test('flat Rs 10 across three Rs 100 lines: shares 3.34/3.33/3.33', () {
    final lines = [_line(100, 18), _line(100, 18), _line(100, 18)];
    final t =
        _totals(lines, type: InvoiceDiscountType.amount, value: 10);
    // 10/3 = 3.333… per line; the rounding remainder (0.01) goes on the
    // largest line (the first on a tie) so the shares still sum to 10.
    expect(t.subtotal, 290.0);
    expect(t.invoiceDiscountAmount, 10.0);
    expect(t.tax, 52.2);
    expect(t.total, 342.2);
    _expectReconciles(
        InvoiceTotalsCalculator.applyInvoiceDiscount(
                lines: lines,
                invoiceDiscountType: InvoiceDiscountType.amount,
                invoiceDiscountValue: 10)
            .lines,
        t);
  });

  test('10% off three Rs 333.33 lines: discount stays exactly 100.00', () {
    final lines = [_line(333.33, 18), _line(333.33, 18), _line(333.33, 18)];
    final t = _totals(lines, value: 10);
    // 10% of 999.99 is 99.999; rounded shares 33.33 x3 + 0.01 remainder.
    expect(t.subtotal, 899.99);
    expect(t.invoiceDiscountAmount, 100.0);
    expect(t.tax, 162.0);
    expect(t.total, 1061.99);
    _expectReconciles(
        InvoiceTotalsCalculator.applyInvoiceDiscount(
                lines: lines,
                invoiceDiscountType: InvoiceDiscountType.percent,
                invoiceDiscountValue: 10)
            .lines,
        t);
  });

  // ── Tax modes and charges ──

  test('global mode: tax on the rounded subtotal, 3x333.33 @18%', () {
    final t = _totals([_line(333.33, 18, quantity: 3)],
        taxMode: TaxMode.global, globalTaxRate: 0.18);
    // Pre-fix: 999.99 * 0.18 = 179.9982, total 1179.9882.
    expect(t.subtotal, 999.99);
    expect(t.tax, 180.0);
    expect(t.total, 1179.99);
  });

  test('inclusive taxable charge rounds in the aggregates', () {
    final t = _totals(
      [_line(1000, 18)],
      additionalCosts: const [
        AdditionalCost(
            label: 'Freight',
            amount: 100,
            taxable: true,
            taxRate: 18,
            inclusive: true),
      ],
    );
    // Charge net 100/1.18 = 84.7457… → 84.75; charge tax 15.2542… → 15.25.
    expect(t.taxableChargesTotal, 84.75);
    expect(t.chargesTax, 15.25);
    expect(t.additionalCostsTotal, 84.75);
    expect(t.tax, 195.25);
    expect(t.total, 1280.0);
  });

  // ── Invoice model: the printed components reconcile ──

  test('Invoice getters reconcile exactly (3x99.99 @18%)', () {
    final inv = Invoice(
      id: 'inv-l11',
      invoiceNumber: '1',
      customer: Customer(
          id: 'c1',
          name: 'Cust',
          email: '',
          phone: '',
          address: '',
          gstin: ''),
      items: [
        InvoiceItem(product: _product(99.99, 18), quantity: 3),
      ],
      date: DateTime(2026, 11, 5),
      type: 'Invoice',
      taxMode: TaxMode.perItem,
      taxRate: 0,
      placeOfSupply: '33',
    );
    expect(inv.subtotal, 299.97);
    expect(inv.tax, 53.99);
    expect(inv.total, 353.96);
    expect(_r2(inv.lineAmounts.fold(0.0, (s, l) => s + l.lineTotal)),
        inv.subtotal);
    expect(_r2(inv.lineAmounts.fold(0.0, (s, l) => s + l.itemTax)),
        inv.tax);
    expect(_r2(inv.subtotal + inv.tax + inv.additionalCostsTotal),
        inv.total);
  });
}
