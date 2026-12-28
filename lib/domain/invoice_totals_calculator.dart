import 'package:invoiso/common/common.dart';
import 'package:invoiso/models/additional_cost.dart';

// Price glossary — which "price" to use where:
//
// product.price          Stored catalog price. Tax-inclusive or exclusive
//                         depending on product.priceIncludesTax.
// item.unitPrice          Optional per-invoice override of product.price
//                         (null = use product.price). Same inclusive/exclusive
//                         rule as product.price applies to it too.
// item.effectivePrice     unitPrice ?? product.price. "The price actually
//                         charged for one unit on this invoice." Use this,
//                         never product.price directly, when displaying/
//                         calculating an invoice line.
// netPrice()              effectivePrice with tax backed out (only when
//                         priceIncludesTax is true). "What the unit is worth
//                         before tax." Use for tax-exclusive display only —
//                         never feed it back into line()'s `price` param.
// InvoiceLineAmount.lineTotal    Taxable base for the line (qty applied,
//                         discount/extraCost applied, tax backed out if
//                         inclusive). Feeds itemTax and totals().
// InvoiceLineAmount.grossTotal   Same as lineTotal but pre-discount —
//                         used for line-item "before discount" display.
// InvoiceLineAmount.displayTotal Qty × price incl. discount/extraCost,
//                         WITHOUT backing out tax. "What the line item row
//                         shows as its total." == item.total.
// InvoiceLineAmount.itemTax      lineTotal × taxRatePercent/100, rounded
//                         to 2 decimals. == item.taxAmount.
// InvoiceTotals.subtotal/tax/total  Invoice-wide sums of the above across
//                         all lines, AFTER the invoice-level discount (which
//                         reduces the taxable value first) — see totals() below.
//                         Every figure is rounded to 2 decimals (L11), so the
//                         printed components add up exactly to the total.
//
// Rule of thumb: effectivePrice for calculating, netPrice() only for showing
// a tax-exclusive number to the user, displayTotal/total for the row's price tag.

// Money is rounded to 2 decimals (nearest paisa/cent) AT COMPUTATION TIME
// (L11) — never only at display. Every amount the calculator produces is
// already a 2-decimal figure, so the components a user adds up on a printed
// invoice reconcile exactly with the printed total. Same rule the GSTR-1
// builder uses in its `_r` helper: `(v * 100).round() / 100`.
double _round2(double v) => (v * 100).round() / 100;

enum TaxRateFormat {
  fraction,
  percent,
}

class InvoiceLineAmount {
  final double lineTotal;
  final double grossTotal;
  final double discountTotal;
  final double taxRatePercent;
  final double displayTotal;

  const InvoiceLineAmount({
    required this.lineTotal,
    required this.grossTotal,
    required this.discountTotal,
    required this.taxRatePercent,
    required this.displayTotal,
  });

  // lineTotal is already rounded to 2 decimals (see line()); the tax on it
  // is rounded too, so the per-line tax figures sum exactly to totals().tax.
  double get itemTax => _round2(lineTotal * (taxRatePercent / 100));
}

class InvoiceTotals {
  /// Taxable value after line discounts AND the invoice-level discount.
  final double subtotal;
  final double grossSubtotal;
  final double totalDiscount;
  final double tax;
  final double additionalCostsTotal;
  final double invoiceDiscountAmount;
  /// Taxable additional charges (part of [additionalCostsTotal]) and the tax
  /// on them (part of [tax]). Taxable value = [subtotal] + [taxableChargesTotal].
  final double taxableChargesTotal;
  final double chargesTax;
  /// Total before the invoice-level discount was applied (undiscounted
  /// subtotal + undiscounted tax + additional costs). The discount itself is
  /// [invoiceDiscountAmount]; [total] is NOT preDiscountTotal minus the
  /// discount — the discount also lowers the tax, so total is recomputed
  /// from the discounted base instead.
  final double preDiscountTotal;

  const InvoiceTotals({
    required this.subtotal,
    required this.grossSubtotal,
    required this.totalDiscount,
    required this.tax,
    required this.additionalCostsTotal,
    this.invoiceDiscountAmount = 0.0,
    this.taxableChargesTotal = 0.0,
    this.chargesTax = 0.0,
    required this.preDiscountTotal,
  });

  /// Line discounts on the same tax-excluded basis as [grossSubtotal].
  /// [subtotal] is already net of the invoice-level discount too, so the
  /// printed rows reconcile as
  /// grossSubtotal − taxableDiscount − invoiceDiscountAmount + tax = [total].
  /// All three inputs are 2-decimal figures; the difference is rounded so
  /// binary float dust (e.g. 100.05000000000001) never leaks out.
  double get taxableDiscount =>
      _round2(grossSubtotal - subtotal - invoiceDiscountAmount);

  /// subtotal/tax/additionalCostsTotal are all 2-decimal figures; the sum
  /// is rounded so float dust never leaks into the displayed total.
  double get total => _round2(subtotal + tax + additionalCostsTotal)
      .clamp(0.0, double.infinity);
}

class InvoiceTotalsCalculator {
  const InvoiceTotalsCalculator._();

  /// Backs tax out of a tax-inclusive price. Returns [price] unchanged
  /// when the price is exclusive or tax rate is 0.
  static double netPrice({
    required double price,
    required double taxRatePercent,
    required bool priceIncludesTax,
  }) {
    if (!priceIncludesTax || taxRatePercent <= 0) return price;
    return price / (1 + taxRatePercent / 100);
  }

  static InvoiceLineAmount line({
    required double price,
    required double quantity,
    required double discount,
    required bool discountPerUnit,
    bool discountIsPercent = false,
    double extraCost = 0,
    double taxRatePercent = 0,
    bool priceIncludesTax = false,
    TaxMode taxMode = TaxMode.perItem,
    double globalTaxRatePercent = 0,
  }) {
    // % discount applies to price × qty (before extra cost); per-unit vs
    // flat makes no difference for a percentage.
    final discountTotal = _round2(discountIsPercent
        ? price * quantity * discount / 100
        : (discountPerUnit ? discount * quantity : discount));
    final displayTotal = _round2(price * quantity - discountTotal + extraCost);
    // When price is tax-inclusive, back out the tax so lineTotal holds the
    // taxable base — itemTax and every downstream subtotal/tax sum then
    // stay correct without touching the totals() aggregation formula.
    // In global mode the invoice charges globalTaxRatePercent, not the
    // item's own rate, so that's the rate actually baked into the price
    // and the one that must be backed out here.
    final backOutRatePercent =
        taxMode == TaxMode.global ? globalTaxRatePercent : taxRatePercent;
    final taxDivisor = (priceIncludesTax && backOutRatePercent > 0)
        ? (1 + backOutRatePercent / 100)
        : 1.0;
    // L11: round at computation time — a line whose tax-inclusive price
    // backs out to a repeating decimal (e.g. 100/1.18) must not carry
    // sub-paise fractions into the invoice sums.
    final lineTotal = _round2(displayTotal / taxDivisor);
    return InvoiceLineAmount(
      lineTotal: lineTotal,
      // Back out tax here too, so grossSubtotal (pre-discount subtotal,
      // used whenever any line has a discount) stays on the same taxable
      // basis as subtotal — otherwise mixing inclusive/exclusive items
      // with a discount flips the displayed pre-discount figure between
      // tax-inclusive and tax-exclusive depending on which is shown.
      grossTotal: _round2((price * quantity + extraCost) / taxDivisor),
      discountTotal: discountTotal,
      taxRatePercent: taxRatePercent,
      displayTotal: displayTotal,
    );
  }

  static InvoiceLineAmount lineFromDbRow(
    Map<String, dynamic> row, {
    TaxMode taxMode = TaxMode.perItem,
    double globalTaxRatePercent = 0,
  }) {
    final price = (row['unit_price'] as num?)?.toDouble() ??
        (row['product_price'] as num?)?.toDouble() ??
        0.0;
    return line(
      price: price,
      quantity: (row['quantity'] as num?)?.toDouble() ?? 0.0,
      discount: (row['discount'] as num?)?.toDouble() ?? 0.0,
      discountPerUnit: (row['discount_per_unit'] as int?) == 1,
      discountIsPercent: (row['discount_is_percent'] as int?) == 1,
      extraCost: (row['extra_cost'] as num?)?.toDouble() ?? 0.0,
      taxRatePercent: (row['product_tax_rate'] as num?)?.toDouble() ?? 0.0,
      priceIncludesTax: (row['product_price_includes_tax'] as int?) == 1,
      taxMode: taxMode,
      globalTaxRatePercent: globalTaxRatePercent,
    );
  }

  /// Taxable value of charge [c] on an invoice (tax backed out when
  /// inclusive), or null when the charge is not taxed there.
  static double? chargeTaxableValue(
      AdditionalCost c, TaxMode taxMode, double globalRateFraction) {
    if (!c.taxable || taxMode == TaxMode.none) return null;
    return c.netAmount(
        taxMode == TaxMode.global ? globalRateFraction * 100 : c.taxRate);
  }

  /// Taxed charges of one document (rate %, taxable value, tax, HSN/SAC) —
  /// same rule as [totals]. Used by the tax reports and the GSTR-1 export.
  static List<({double rate, double taxable, double tax, String hsn})>
      taxedCharges(Iterable<AdditionalCost> costs, TaxMode mode,
          double globalRateFraction) {
    final out = <({double rate, double taxable, double tax, String hsn})>[];
    for (final c in costs) {
      if (chargeTaxableValue(c, mode, globalRateFraction) == null) continue;
      final t = totals(
          lines: const [],
          taxMode: mode,
          globalTaxRate: globalRateFraction,
          additionalCosts: [c]);
      out.add((
        rate: mode == TaxMode.global ? globalRateFraction * 100 : c.taxRate,
        taxable: t.taxableChargesTotal,
        tax: t.chargesTax,
        hsn: c.hsn.trim(),
      ));
    }
    return out;
  }

  /// Applies the invoice-level discount to [lines] and returns the
  /// discounted lines plus the discount actually allocated. GST rule: the
  /// discount reduces the TAXABLE VALUE first, and tax is then recomputed
  /// on the discounted base (see [totals]).
  ///
  /// Allocation is pro-rata by each line's [InvoiceLineAmount.lineTotal].
  /// A percent discount scales every line by (1 − value/100); a flat
  /// discount splits the same way, capped so no line goes below zero and
  /// the total allocated equals the discount (any rounding remainder goes
  /// on the largest line). A discount larger than the subtotal allocates
  /// the whole subtotal and no more. The discount applies to item lines
  /// ONLY — additional costs are never discounted.
  ///
  /// L11: each line's share is rounded to 2 decimals and any rounding
  /// remainder goes on the largest line, so every discounted lineTotal is
  /// an exact 2-decimal figure and the shares still sum exactly to the
  /// discount — otherwise the discounted bases would carry sub-paise
  /// fractions into totals() and the printed lines would not add up.
  static ({List<InvoiceLineAmount> lines, double discountAmount})
      applyInvoiceDiscount({
    required List<InvoiceLineAmount> lines,
    required InvoiceDiscountType invoiceDiscountType,
    required double invoiceDiscountValue,
  }) {
    if (invoiceDiscountValue <= 0 || lines.isEmpty) {
      return (lines: lines, discountAmount: 0.0);
    }
    // Only positive bases absorb discount; a zero/negative line is left alone.
    final bases = [
      for (final l in lines) l.lineTotal > 0 ? l.lineTotal : 0.0
    ];
    final baseTotal = bases.fold(0.0, (a, b) => a + b);
    if (baseTotal <= 0) return (lines: lines, discountAmount: 0.0);

    final List<double> rawShares;
    if (invoiceDiscountType == InvoiceDiscountType.percent) {
      final factor = (invoiceDiscountValue / 100).clamp(0.0, 1.0);
      rawShares = [for (final b in bases) b * factor];
    } else {
      final discount = invoiceDiscountValue.clamp(0.0, baseTotal);
      rawShares = [for (final b in bases) discount * b / baseTotal];
    }
    // Round each share to 2 decimals; the rounded shares can be a paisa
    // off the discount, so put the difference on the largest line.
    final shares = [for (final s in rawShares) _round2(s)];
    final target = _round2(rawShares.fold(0.0, (a, b) => a + b));
    final remainder = _round2(target - shares.fold(0.0, (a, b) => a + b));
    if (remainder != 0) {
      var largest = 0;
      for (var i = 1; i < bases.length; i++) {
        if (bases[i] > bases[largest]) largest = i;
      }
      shares[largest] =
          (shares[largest] + remainder).clamp(0.0, bases[largest]);
    }

    final discounted = <InvoiceLineAmount>[];
    var allocated = 0.0;
    for (var i = 0; i < lines.length; i++) {
      final l = lines[i];
      // grossTotal / discountTotal / displayTotal are pre-invoice-discount
      // (line-level) figures; only the taxable base moves, so itemTax —
      // lineTotal × rate — follows it automatically.
      final discountedTotal = l.lineTotal > 0
          ? _round2(l.lineTotal - shares[i]).clamp(0.0, double.infinity)
          : l.lineTotal;
      allocated += l.lineTotal - discountedTotal;
      discounted.add(InvoiceLineAmount(
        lineTotal: discountedTotal,
        grossTotal: l.grossTotal,
        discountTotal: l.discountTotal,
        taxRatePercent: l.taxRatePercent,
        displayTotal: l.displayTotal,
      ));
    }
    return (lines: discounted, discountAmount: allocated);
  }

  static InvoiceTotals totals({
    required Iterable<InvoiceLineAmount> lines,
    required TaxMode taxMode,
    required double globalTaxRate,
    TaxRateFormat globalTaxRateFormat = TaxRateFormat.fraction,
    Iterable<AdditionalCost> additionalCosts = const [],
    InvoiceDiscountType invoiceDiscountType = InvoiceDiscountType.percent,
    double invoiceDiscountValue = 0,
  }) {
    final undiscounted = lines.toList();
    double undiscountedSubtotal = 0;
    double grossSubtotal = 0;
    double totalDiscount = 0;
    double undiscountedItemTax = 0;

    for (final line in undiscounted) {
      undiscountedSubtotal += line.lineTotal;
      grossSubtotal += line.grossTotal;
      totalDiscount += line.discountTotal;
      if (taxMode == TaxMode.perItem) undiscountedItemTax += line.itemTax;
    }

    final globalRateFraction = globalTaxRateFormat == TaxRateFormat.percent
        ? globalTaxRate / 100
        : globalTaxRate;
    final undiscountedTax = switch (taxMode) {
      TaxMode.global => undiscountedSubtotal * globalRateFraction,
      TaxMode.perItem => undiscountedItemTax,
      TaxMode.none => 0.0,
    };

    // Invoice-level discount first: it reduces the taxable value, and tax
    // is then recomputed on the discounted base. Additional costs are not
    // discounted (see applyInvoiceDiscount).
    final discounted = applyInvoiceDiscount(
      lines: undiscounted,
      invoiceDiscountType: invoiceDiscountType,
      invoiceDiscountValue: invoiceDiscountValue,
    );
    final discountedLines = discounted.lines;
    final invoiceDiscountAmount = discounted.discountAmount;

    double subtotal = 0;
    double itemTax = 0;
    for (final line in discountedLines) {
      subtotal += line.lineTotal;
      if (taxMode == TaxMode.perItem) itemTax += line.itemTax;
    }

    final itemsTax = switch (taxMode) {
      TaxMode.global => subtotal * globalRateFraction,
      TaxMode.perItem => itemTax,
      TaxMode.none => 0.0,
    };

    // Taxable charges: global mode uses the invoice rate, per-item mode the
    // charge's own rate, no-tax mode none. Inclusive charges add exactly
    // their amount (tax backed out of it); exclusive ones add tax on top.
    double additionalCostsTotal = 0;
    double taxableChargesTotal = 0;
    double chargesTax = 0;
    for (final c in additionalCosts) {
      final net = chargeTaxableValue(c, taxMode, globalRateFraction);
      if (net == null) {
        additionalCostsTotal += c.amount;
        continue;
      }
      additionalCostsTotal += net;
      taxableChargesTotal += net;
      chargesTax += c.inclusive
          ? c.amount - net
          : c.amount *
              (taxMode == TaxMode.global ? globalRateFraction : c.taxRate / 100);
    }
    final tax = itemsTax + chargesTax;

    // L11: round the aggregates to 2 decimals at computation time. The
    // line figures feeding them are already 2-decimal (see line() and
    // applyInvoiceDiscount); the sums are rounded here so binary float
    // dust and the unrounded charge bases (chargeTaxableValue backs tax
    // out of an inclusive amount) never leak into a stored total.
    return InvoiceTotals(
      subtotal: _round2(subtotal),
      grossSubtotal: _round2(grossSubtotal),
      totalDiscount: _round2(totalDiscount),
      tax: _round2(tax),
      additionalCostsTotal: _round2(additionalCostsTotal),
      invoiceDiscountAmount: _round2(invoiceDiscountAmount),
      taxableChargesTotal: _round2(taxableChargesTotal),
      chargesTax: _round2(chargesTax),
      preDiscountTotal: _round2(
          undiscountedSubtotal + undiscountedTax + additionalCostsTotal),
    );
  }
}
