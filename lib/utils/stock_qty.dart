/// A stock quantity: at most 3 decimals (0.1 + 0.2 stays 0.3), and an int when
/// whole, so 10 kg shows as "10", not "10.0".
num stockQty(num value) {
  final rounded = (value * 1000).round() / 1000;
  return rounded == rounded.roundToDouble() ? rounded.toInt() : rounded;
}

/// Typed or imported stock; null when it isn't a number.
num? parseStockQty(String text) {
  final value = double.tryParse(text.trim());
  return value == null || !value.isFinite ? null : stockQty(value);
}
