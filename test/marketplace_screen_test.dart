import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/screens/marketplace_screen.dart';
import 'package:invoiso/services/licensing/template_catalog.dart';

final _catalog = jsonEncode({
  'version': 1,
  'templates': [
    {
      'id': 'harbor', 'name': 'Harbor', 'featured': true,
      'images': ['https://example.com/harbor/page1.webp', 'https://example.com/harbor/page2.webp'],
      'samplePdf': 'https://example.com/harbor/sample.pdf',
      'rating': {'average': 4.5, 'count': 2}, 'downloads': 1234, 'tagline': 'Navy-bordered invoice with an amber title tab',
      'free': false, 'status': 'available', 'price': {'INR': 799, 'USD': 10}, 'category': 'Business',
      'page': 'https://marketplace.invoiso.co.in/t/harbor/',
    },
    {
      'id': 'teal-services', 'name': 'Teal Services', 'tagline': 'Clean services invoice',
      'free': true, 'status': 'available', 'category': 'Services', 'downloads': 5, 'page': 'https://marketplace.invoiso.co.in/t/teal-services/',
    },
    {
      'id': 'ledger', 'name': 'Ledger', 'tagline': 'Typewriter-style monospace invoice',
      'free': false, 'status': 'coming-soon', 'price': {'INR': 799, 'USD': 10}, 'category': 'Business',
      'page': 'https://marketplace.invoiso.co.in/t/ledger/',
    },
  ],
});

// No disk in widget tests: pictures resolve at once (placeholder), so no endless loading pulse.
StoreThumbnailCache _noPictures() => StoreThumbnailCache(baseDir: () async => throw UnsupportedError('no disk'));

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> settle(WidgetTester tester) async {
    // Catalogue, licences and installed templates load with real async I/O.
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump();
    }
  }

  Future<AppLocalizations> pump(WidgetTester tester, Size size, {TemplateCatalogService? service}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    service ??= TemplateCatalogService(client: MockClient((_) async => http.Response(_catalog, 200)));
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MarketplaceScreen(catalogService: service, thumbnailCache: _noPictures()),
      ),
    ));
    await settle(tester);
    return AppLocalizations.of(tester.element(find.byType(MarketplaceScreen)))!;
  }

  testWidgets('Templates tab lists the catalogue as cards with the right buttons', (tester) async {
    final l10n = await pump(tester, const Size(1200, 900));
    expect(find.text(l10n.navMarketplace), findsOneWidget);
    expect(find.text(l10n.marketplaceTabTemplates), findsOneWidget);
    expect(find.text(l10n.marketplaceTabMine), findsOneWidget);
    expect(find.text('Harbor'), findsOneWidget);
    expect(find.text('Teal Services'), findsOneWidget);
    expect(find.text('Ledger'), findsOneWidget);
    expect(find.text(l10n.storeBuy), findsOneWidget); // Harbor only (Ledger is coming soon)
    expect(find.text(l10n.storeGetFree), findsOneWidget); // Teal
    expect(find.text(l10n.storeFree), findsOneWidget); // Teal's tag
    expect(find.text(l10n.storeComingSoon), findsOneWidget); // Ledger: a disabled button, not a tag
    final soon = tester.widget<ButtonStyleButton>(
        find.ancestor(of: find.text(l10n.storeComingSoon), matching: find.bySubtype<ButtonStyleButton>()));
    expect(soon.onPressed, isNull);
    expect(find.byTooltip(l10n.storeComingSoon), findsOneWidget);
    expect(find.text('Business'), findsNWidgets(2)); // category tags
    expect(find.text(l10n.storeFeatured), findsOneWidget); // Harbor's tag
    expect(find.text('4.5'), findsOneWidget); // Harbor's rating
    expect(find.text('(2)'), findsOneWidget);
    expect(find.text(l10n.storeDownloadCount('1.23K')), findsOneWidget);
    expect(find.text(l10n.storeDownloadCount('5')), findsNothing); // below the threshold
    expect(find.text(l10n.storePreview), findsNWidgets(3));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Preview shows the details, the main action and View on website', (tester) async {
    final l10n = await pump(tester, const Size(1200, 900));
    await tester.tap(find.text(l10n.storePreview).first); // Harbor
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('Harbor'), findsNWidgets(2));
    expect(find.text(l10n.storeBuy), findsNWidgets(2));
    expect(find.text(l10n.storeViewOnWebsite), findsOneWidget);
    expect(find.text(l10n.storeSamplePdf), findsOneWidget);
    expect(find.text('· ${l10n.storeReviewCount(2)}'), findsOneWidget);
    expect(find.text(l10n.storeSubtitle), findsOneWidget);
    // Page 1 / 2 buttons.
    expect(find.widgetWithText(ChoiceChip, '2'), findsOneWidget);
    await tester.tap(find.widgetWithText(ChoiceChip, '2'));
    await tester.pumpAndSettle();
    expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, '2')).selected, isTrue);
    await tester.tap(find.byTooltip(l10n.actionClose));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('search, filter and My Templates; empty results never say offline', (tester) async {
    final l10n = await pump(tester, const Size(1200, 900));
    await tester.enterText(find.byType(TextField), 'teal');
    await tester.pump();
    expect(find.text('Harbor'), findsNothing);
    expect(find.text('Teal Services'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump();
    expect(find.text(l10n.storeNoMatches), findsOneWidget);
    expect(find.text(l10n.storeOffline), findsNothing);
    await tester.enterText(find.byType(TextField), '');
    await tester.pump();

    await tester.tap(find.text(l10n.storeFilterAll));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.storeFilterPaid).last);
    await tester.pumpAndSettle();
    expect(find.text('Teal Services'), findsNothing);
    expect(find.text('Harbor'), findsOneWidget);
    await tester.tap(find.text(l10n.storeFilterPaid));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Services').last); // category from the catalogue
    await tester.pumpAndSettle();
    expect(find.text('Teal Services'), findsOneWidget);
    expect(find.text('Harbor'), findsNothing);

    await tester.tap(find.text(l10n.marketplaceTabMine));
    await tester.pump();
    expect(find.text(l10n.storeNoMatches), findsOneWidget); // filter still on
    await tester.tap(find.text('Services').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.storeFilterAll).last);
    await tester.pumpAndSettle();
    expect(find.text(l10n.storeMineEmpty), findsOneWidget); // nothing bought or installed here
    expect(tester.takeException(), isNull);
  });

  testWidgets('offline with a saved list: the list, an offline note and Retry', (tester) async {
    // Saved copy from an earlier visit.
    await TemplateCatalogService(client: MockClient((_) async => http.Response(_catalog, 200))).refresh();
    var online = false;
    final service = TemplateCatalogService(client: MockClient((_) async {
      if (!online) throw Exception('offline');
      return http.Response(_catalog, 200);
    }));
    final l10n = await pump(tester, const Size(1200, 900), service: service);
    expect(find.text('Harbor'), findsOneWidget);
    expect(find.text(l10n.storeOfflineCached), findsOneWidget);
    online = true;
    await tester.tap(find.text(l10n.actionRetry));
    await settle(tester);
    expect(find.text(l10n.storeOfflineCached), findsNothing);
    expect(find.text('Harbor'), findsOneWidget);
  });

  testWidgets('offline, never loaded: message with Retry', (tester) async {
    final service = TemplateCatalogService(client: MockClient((_) async => throw Exception('offline')));
    final l10n = await pump(tester, const Size(1200, 900), service: service);
    expect(find.text(l10n.storeOffline), findsOneWidget);
    expect(find.text(l10n.actionRetry), findsOneWidget);
  });

  testWidgets('large catalogue: only visible rows are built; scrolling reaches the end', (tester) async {
    final big = jsonEncode({
      'templates': [
        for (var i = 0; i < 200; i++) {'id': 't$i', 'name': 'Template $i', 'free': true, 'status': 'coming-soon'},
      ],
    });
    final service = TemplateCatalogService(client: MockClient((_) async => http.Response(big, 200)));
    await pump(tester, const Size(1200, 900), service: service);
    expect(find.text('Template 0'), findsOneWidget);
    expect(find.text('Template 199'), findsNothing);
    expect(find.textContaining(RegExp(r'^Template \d+$')).evaluate().length, lessThan(40));
    await tester.scrollUntilVisible(find.text('Template 199'), 2000, scrollable: find.byType(Scrollable).last);
    expect(find.text('Template 199'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('first load shows skeleton cards, then the catalogue', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final service = TemplateCatalogService(client: MockClient((_) async => http.Response(_catalog, 200)));
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MarketplaceScreen(catalogService: service, thumbnailCache: _noPictures()),
      ),
    ));
    await tester.pump();
    expect(find.byKey(const Key('store_skeleton')), findsOneWidget);
    expect(find.text('Harbor'), findsNothing);
    await settle(tester);
    expect(find.byKey(const Key('store_skeleton')), findsNothing);
    expect(find.text('Harbor'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('narrow window: one card per row, no overflow', (tester) async {
    final l10n = await pump(tester, const Size(420, 800));
    expect(find.text('Harbor'), findsOneWidget);
    await tester.ensureVisible(find.text(l10n.storePreview).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.storePreview).first); // Preview stacks page over details
    await tester.pumpAndSettle();
    expect(find.text(l10n.storeViewOnWebsite), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
