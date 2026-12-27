// Markup % (MarkupPlan.md): the calculator and the field. On the product form:
// product_form_test.dart.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invoiso/domain/markup_calculator.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/widgets/markup_field.dart';

void main() {
  test('price from cost + markup', () {
    expect(MarkupCalculator.price(cost: 100, markupPercent: 25), 125);
    expect(MarkupCalculator.price(cost: 99.99, markupPercent: 33.33), 133.32);
    expect(MarkupCalculator.price(cost: 100, markupPercent: -10), 90);
    expect(MarkupCalculator.price(cost: 100, markupPercent: -150), 0);
    expect(MarkupCalculator.price(cost: 0, markupPercent: 25), isNull);
    expect(
        MarkupCalculator.price(
            cost: 100, markupPercent: 25, taxRatePercent: 18, priceIncludesTax: true),
        147.5);
    expect(
        MarkupCalculator.price(cost: 100, markupPercent: 25, taxRatePercent: 18), 125);
  });

  test('markup from cost + price', () {
    expect(MarkupCalculator.percent(cost: 100, price: 125), 25);
    expect(MarkupCalculator.percent(cost: 100, price: 80), -20);
    expect(MarkupCalculator.percent(cost: 0, price: 80), isNull);
    expect(
        MarkupCalculator.percent(
            cost: 100, price: 147.5, taxRatePercent: 18, priceIncludesTax: true),
        25);
  });

  group('MarkupField', () {
    late TextEditingController cost, price, tax;

    Future<void> pump(WidgetTester tester, {bool inclusive = false}) =>
        tester.pumpWidget(MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Column(children: [
              TextField(key: const Key('cost'), controller: cost),
              TextField(key: const Key('price'), controller: price),
              MarkupField(
                  cost: cost, price: price, taxRate: tax, priceIncludesTax: inclusive),
            ]),
          ),
        ));

    void init(String c, String p, [String t = '18']) {
      cost = TextEditingController(text: c);
      price = TextEditingController(text: p);
      tax = TextEditingController(text: t);
    }

    final markup = find.descendant(
        of: find.byType(MarkupField), matching: find.byType(TextField));
    String shown(WidgetTester t) => t.widget<TextField>(markup).controller!.text;

    testWidgets('opening shows the markup and leaves the price', (tester) async {
      init('100', '133.333');
      await pump(tester);
      expect(shown(tester), '33.33');
      expect(price.text, '133.333');
    });

    testWidgets('whole markups keep their zeros', (tester) async {
      init('100', '200');
      await pump(tester);
      expect(shown(tester), '100');
    });

    testWidgets('cost change keeps the price until a markup is typed', (tester) async {
      init('100', '125');
      await pump(tester);
      await tester.enterText(find.byKey(const Key('cost')), '50');
      expect(price.text, '125');
      expect(shown(tester), '150');

      await tester.enterText(markup, '20');
      expect(price.text, '60.00');
      // Cleared and retyped: the typed markup is kept.
      await tester.enterText(find.byKey(const Key('cost')), '');
      expect(price.text, '60.00');
      await tester.enterText(find.byKey(const Key('cost')), '200');
      expect(price.text, '240.00');
      expect(shown(tester), '20');

      // A typed price wins again.
      await tester.enterText(find.byKey(const Key('price')), '300');
      expect(shown(tester), '50');
      await tester.enterText(find.byKey(const Key('cost')), '150');
      expect(price.text, '300');
      expect(shown(tester), '100');
    });

    testWidgets('markup typed before the cost', (tester) async {
      init('', '');
      await pump(tester);
      await tester.enterText(markup, '25');
      expect(price.text, '');
      await tester.enterText(find.byKey(const Key('cost')), '80');
      expect(price.text, '100.00');
    });

    testWidgets('ticking "price includes tax"', (tester) async {
      init('100', '');
      await pump(tester);
      await tester.enterText(markup, '25');
      expect(price.text, '125.00');
      await pump(tester, inclusive: true);
      await tester.pump();
      expect(price.text, '147.50');
      tax.text = '5';
      expect(price.text, '131.25');
    });

    testWidgets('the first typed price already counts', (tester) async {
      init('100', '125');
      await pump(tester);
      await tester.enterText(find.byKey(const Key('price')), '110');
      expect(shown(tester), '10');
    });

    testWidgets('half-typed and out of range values do nothing odd', (tester) async {
      init('100', '125');
      await pump(tester);
      await tester.enterText(markup, '-');
      expect(price.text, '125');
      await tester.enterText(markup, '-100');
      expect(price.text, '0.00');
      await tester.enterText(markup, '12.345'); // 2 decimals only
      expect(shown(tester), '-100');
      init('9999999999', '1');
      await pump(tester);
      await tester.enterText(markup, '50'); // over the 10-digit cap
      expect(price.text, '1');
    });

    testWidgets('closed: stops listening, so the fields can be freed', (tester) async {
      init('100', '125');
      await pump(tester);
      await tester.pumpWidget(const SizedBox());
      for (final c in [cost, price, tax]) {
        // ignore: invalid_use_of_protected_member
        expect(c.hasListeners, isFalse);
        c.dispose();
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('clearing the markup leaves the price', (tester) async {
      init('100', '125');
      await pump(tester);
      await tester.enterText(markup, '');
      expect(price.text, '125');
    });
  });
}
