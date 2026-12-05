// N1: the 10-digit input cap (AppFormatters.amountInputCap) and its
// programmatic twin for CSV import (AppFormatters.exceedsInputCap).
// The cap is exercised here at the formatter level — the same formatter
// instance is wired to the invoice discount, additional-charges amount,
// per-item and default tax-rate fields. Pumping the whole invoice screen
// just for this was judged not worth it: there is no per-field seam and
// the formatter is the whole behaviour. The CSV import path itself has
// no test seam either (the check lives in the screen's _importCsv); the
// rule it calls is covered here.
import 'package:flutter_test/flutter_test.dart';
import 'package:invoiso/utils/formatters.dart';

void main() {
  TextEditingValue value(String text) => TextEditingValue(text: text);

  String apply(String oldText, String newText) =>
      AppFormatters.amountInputCap
          .formatEditUpdate(value(oldText), value(newText))
          .text;

  group('amountInputCap', () {
    test('accepts up to 10 digits before the decimal point', () {
      expect(apply('', '1234567890'), '1234567890');
      expect(apply('1234567890', '1234567890.99'), '1234567890.99');
      expect(apply('', '9999999999.99'), '9999999999.99');
    });

    test('rejects an 11th integer digit, keeping the old value', () {
      expect(apply('1234567890', '12345678901'), '1234567890');
      expect(apply('', '10000000000'), '');
    });

    test('fractional digits do not count towards the cap', () {
      expect(apply('1234567890.9', '1234567890.99'), '1234567890.99');
    });

    test('a leading minus does not count, so negative charges still type',
        () {
      expect(apply('', '-1234567890'), '-1234567890');
      expect(apply('-1234567890', '-1234567890.5'), '-1234567890.5');
    });

    test('a negative value with 11 digits is still rejected', () {
      expect(apply('-1234567890', '-12345678901'), '-1234567890');
    });
  });

  group('exceedsInputCap (CSV import twin of the cap)', () {
    test('boundary: 10 digits pass, 10^10 fails', () {
      expect(AppFormatters.exceedsInputCap(9999999999.99), isFalse);
      expect(AppFormatters.exceedsInputCap(10000000000), isTrue);
      expect(AppFormatters.exceedsInputCap(9999999999), isFalse);
    });

    test('absurd values fail on either sign', () {
      expect(AppFormatters.exceedsInputCap(1e59), isTrue);
      expect(AppFormatters.exceedsInputCap(-1e59), isTrue);
      expect(AppFormatters.exceedsInputCap(-10000000000), isTrue);
    });

    test('ordinary values pass', () {
      expect(AppFormatters.exceedsInputCap(0), isFalse);
      expect(AppFormatters.exceedsInputCap(0.01), isFalse);
      expect(AppFormatters.exceedsInputCap(-42.5), isFalse);
    });
  });
}
