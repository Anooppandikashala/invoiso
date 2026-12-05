// L5 UPI QR encoding + INR-only QR: the UPI ID in the `upi://pay`
// payload is percent-encoded (like the name and note already were), so a
// crafted ID cannot inject extra parameters; the QR is rendered only for
// INR invoices; and UPI IDs with &, ?, # or whitespace are refused at
// save time (UpiEntry.isValidId, enforced in Company Info).
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:invoiso/common/common.dart';
import 'package:invoiso/services/pdf/pdf_widgets.dart';

void main() {
  group('buildUpiPayUri', () {
    test('UPI ID with & is encoded and cannot inject parameters', () {
      const rawId = 'shop&am=0.01@okhdfcbank';
      final uri = buildUpiPayUri(
        upiId: rawId,
        companyName: 'Acme Pvt Ltd',
        amount: 1062,
        currencyCode: 'INR',
        invoiceId: 'INV-1',
      );
      // The raw '&' inside the ID must not survive as a separator.
      final parsed = Uri.parse(uri);
      expect(parsed.queryParameters['pa'], rawId);
      expect(parsed.queryParameters['am'], '1062.00');
      expect(parsed.queryParameters.keys.toSet(),
          {'pa', 'pn', 'am', 'cu', 'tn'});
      expect(uri, contains('pa=shop%26am%3D0.01%40okhdfcbank'));
    });

    test('? and # in the UPI ID are encoded too', () {
      final uri = buildUpiPayUri(
        upiId: 'a?b#c@okhdfcbank',
        companyName: 'Acme',
        amount: 10,
        currencyCode: 'INR',
        invoiceId: 'INV-2',
      );
      expect(Uri.parse(uri).queryParameters['pa'], 'a?b#c@okhdfcbank');
      expect(uri, contains('pa=a%3Fb%23c%40okhdfcbank'));
    });

    test('INR payload values are unchanged (amount format untouched)', () {
      final uri = buildUpiPayUri(
        upiId: 'business@okhdfcbank',
        companyName: 'Acme Pvt Ltd',
        amount: 1062,
        currencyCode: 'INR',
        invoiceId: 'INV-1',
      );
      expect(Uri.parse(uri).queryParameters, {
        'pa': 'business@okhdfcbank',
        'pn': 'Acme Pvt Ltd',
        'am': '1062.00',
        'cu': 'INR',
        'tn': 'Invoice INV-1',
      });
    });
  });

  group('buildUpiQrSection currency gate', () {
    pw.Widget section(String currencyCode) => buildUpiQrSection(
          upiId: 'business@okhdfcbank',
          companyName: 'Acme Pvt Ltd',
          amount: 1062,
          currencyCode: currencyCode,
          invoiceId: 'INV-1',
          accentColor: PdfColors.blue,
        );

    test('INR invoice renders the QR box', () {
      expect(section('INR'), isNot(isA<pw.SizedBox>()));
      expect(section('inr'), isNot(isA<pw.SizedBox>()));
    });

    test('non-INR invoice yields no QR', () {
      for (final code in ['USD', 'EUR', 'GBP', 'AED']) {
        expect(section(code), isA<pw.SizedBox>(),
            reason: 'no UPI QR for $code');
      }
    });
  });

  group('UpiEntry.isValidId (save-time validation)', () {
    test('plain IDs are valid', () {
      expect(UpiEntry.isValidId('business@okhdfcbank'), isTrue);
      expect(UpiEntry.isValidId('name@okaxis'), isTrue);
    });

    test('IDs with &, ?, # or whitespace are rejected', () {
      expect(UpiEntry.isValidId('a&b@okhdfcbank'), isFalse);
      expect(UpiEntry.isValidId('a?b@okhdfcbank'), isFalse);
      expect(UpiEntry.isValidId('a#b@okhdfcbank'), isFalse);
      expect(UpiEntry.isValidId('a b@okhdfcbank'), isFalse);
      expect(UpiEntry.isValidId('a\tb@okhdfcbank'), isFalse);
    });

    test('empty ID is not valid', () {
      expect(UpiEntry.isValidId(''), isFalse);
    });
  });
}
