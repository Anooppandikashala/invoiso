import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/services/backend_services.dart';

/// Leading characters that make Excel/LibreOffice treat a cell as a formula.
const _csvFormulaTriggers = ['=', '+', '-', '@', '\t', '\r'];
final _csvPlainNumber = RegExp(r'^-?[\d,]*\.?\d+$');

/// Prefixes formula-like text with `'` so spreadsheets show it as text
/// instead of executing it (CSV formula injection). Plain numbers such as
/// negative amounts are left untouched.
String _neutralizeCsvFormula(String s) {
  if (s.isEmpty || !_csvFormulaTriggers.contains(s[0])) return s;
  if (_csvPlainNumber.hasMatch(s)) return s;
  return "'$s";
}

/// Reverses [_neutralizeCsvFormula] so re-importing an exported CSV
/// doesn't keep the added `'`.
String stripCsvFormulaGuard(String s) =>
    s.length > 1 && s[0] == "'" && _csvFormulaTriggers.contains(s[1])
        ? s.substring(1)
        : s;

/// Windows-1252 characters for bytes 0x80–0x9F (0 = unassigned, kept as-is).
const _cp1252High = [
  0x20AC, 0, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
  0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, 0, 0x017D, 0,
  0, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
  0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, 0, 0x017E, 0x0178,
];

/// Decodes an imported CSV file: strips a UTF-8 BOM, falls back to
/// Windows-1252 when the bytes aren't valid UTF-8 (Excel "CSV (Comma
/// delimited)"), and normalises CRLF / CR line endings to `\n`.
String decodeCsvBytes(List<int> bytes) {
  if (bytes.length >= 3 && bytes[0] == 0xEF && bytes[1] == 0xBB && bytes[2] == 0xBF) {
    bytes = bytes.sublist(3);
  }
  String text;
  try {
    text = utf8.decode(bytes);
  } on FormatException {
    text = String.fromCharCodes(bytes.map((b) =>
        b >= 0x80 && b <= 0x9F && _cp1252High[b - 0x80] != 0 ? _cp1252High[b - 0x80] : b));
  }
  return text.replaceAll(RegExp(r'\r\n?'), '\n');
}

/// Converts a list of rows to CSV with every field double-quoted.
/// Internal double quotes are escaped by doubling them (RFC 4180).
String buildQuotedCsv(List<List<dynamic>> rows) {
  return rows.map((row) {
    return row.map((cell) {
      final s = _neutralizeCsvFormula(cell.toString()).replaceAll('"', '""');
      return '"$s"';
    }).join(',');
  }).join('\n');
}

class AppFormatters {
  static final _dateFormat = DateFormat('dd MMM yyyy');
  static final _numberFormat = NumberFormat('#,##0.00');

  static String formatDate(DateTime? date) =>
      date != null ? _dateFormat.format(date) : 'Unknown date';

  static String formatShortDate(DateTime? date, {String pattern = 'dd/MM/yyyy'}) =>
      date != null ? DateFormat(pattern).format(date) : '-';

  static String formatAmount(double amount, String symbol) =>
      '$symbol ${_numberFormat.format(amount)}';

  /// Tax rate percent for display: up to 2 decimals, trailing zeros
  /// trimmed — 18 → "18", 8.5 → "8.5", 10.25 → "10.25".
  static String formatTaxRate(num rate) =>
      rate.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');

  /// Tax rate input: 0–100 with up to 2 decimals.
  static final taxRateInputPattern = RegExp(r'^\d{0,3}(\.\d{0,2})?$');

  /// Ignores a keystroke that breaks [pattern] (e.g. a 3rd decimal). An
  /// "allow" filter with a whole-text pattern would clear the field instead.
  static TextInputFormatter inputMatching(RegExp pattern) =>
      TextInputFormatter.withFunction((oldValue, newValue) =>
          pattern.hasMatch(newValue.text) ? newValue : oldValue);

  /// Amount / quantity inputs: at most 10 digits before the decimal point.
  /// Huge values (e.g. 1e59 from a held-down key) hang fl_chart (#119).
  static final amountInputCap = TextInputFormatter.withFunction(
      (oldValue, newValue) =>
          newValue.text.replaceFirst('-', '').split('.').first.length > 10
              ? oldValue
              : newValue);

  /// Largest magnitude a capped amount/quantity may hold: 10 digits before
  /// the decimal point, matching [amountInputCap] — |value| < 10^10.
  /// The programmatic twin of the input cap, for paths with no TextField
  /// (CSV import): a value at or above this cannot be typed, so it is
  /// rejected on import instead of being stored.
  static const double maxInputMagnitude = 10000000000;

  /// True when [value] is too large to type into a capped input.
  static bool exceedsInputCap(num value) =>
      value.abs() >= maxInputMagnitude;
}

/// Displayed amounts per the Number format setting (Settings → Invoice
/// Settings). Display only — inputs, CSV exports, the UPI QR amount and the
/// DB keep plain `toStringAsFixed(2)`.
class AmountFormat {
  /// Process-wide cache; [load] refreshes it before a PDF is built.
  static AmountSeparator style = AmountSeparator.none;

  static final _formats = {
    AmountSeparator.none: NumberFormat('0.00', 'en_US'),
    AmountSeparator.international: NumberFormat('#,##0.00', 'en_US'),
    AmountSeparator.indian: NumberFormat('#,##,##0.00', 'en_US'),
  };

  static Future<void> load() async =>
      style = await BackendServices.settings.getAmountSeparator();

  /// 2 decimals, grouped per [style]: 1234567.89 / 1,234,567.89 / 12,34,567.89.
  static String money(double v) => _formats[style]!.format(v);

  /// Like [money], but None falls back to International — for Reports and
  /// Cash Exchange, which always grouped thousands before this setting.
  static String moneyGrouped(double v) => _formats[
          style == AmountSeparator.none ? AmountSeparator.international : style]!
      .format(v);
}

extension StringLimit on String {
  String limit(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return substring(0, maxLength) + suffix;
  }
}
