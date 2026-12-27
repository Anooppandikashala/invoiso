import 'package:invoiso/domain/invoice_totals_calculator.dart';

/// Markup % on cost (MarkupPlan.md): sale price = cost × (1 + markup ÷ 100).
/// Cost is tax-exclusive, so a tax-inclusive price is compared without its tax.
class MarkupCalculator {
  const MarkupCalculator._();

  /// Sale price (2 decimals) for [cost] and [markupPercent]; null when there
  /// is no cost.
  static double? price({
    required double cost,
    required double markupPercent,
    double taxRatePercent = 0,
    bool priceIncludesTax = false,
  }) {
    if (cost <= 0) return null;
    final net = cost * (1 + markupPercent / 100);
    final price = priceIncludesTax && taxRatePercent > 0
        ? net * (1 + taxRatePercent / 100)
        : net;
    return price <= 0 ? 0 : double.parse(price.toStringAsFixed(2));
  }

  /// Markup % (2 decimals) of [price] over [cost]; negative below cost, null
  /// when there is no cost.
  static double? percent({
    required double cost,
    required double price,
    double taxRatePercent = 0,
    bool priceIncludesTax = false,
  }) {
    if (cost <= 0) return null;
    final net = InvoiceTotalsCalculator.netPrice(
        price: price,
        taxRatePercent: taxRatePercent,
        priceIncludesTax: priceIncludesTax);
    return double.parse(((net / cost - 1) * 100).toStringAsFixed(2));
  }
}
