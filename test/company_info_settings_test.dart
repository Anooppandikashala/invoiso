// Settings → Company Information: renders its two SwitchListTiles
// (Show QR Code on Invoices, Show Bank Details on Invoices) without the
// Flutter "ListTile background color or ink splashes may be invisible"
// assertion (each tile's Container used to carry a BoxDecoration
// background color), and toggling one flips its value.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/screens/settings/company_info_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_company_info_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('company_info_test.db');
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 30)));
      await tester.pump();
    }
  }

  testWidgets('renders both tiles and toggles the QR tile', (tester) async {
    // Pre-existing 2.8px RenderFlex overflow in the logo column's
    // "Show on PDF" row (company_info_screen.dart:604) — present on the
    // unmodified base too, in the test font environment, and unrelated to
    // the tile fix. Swallow only overflow reports; every other error
    // (including the ListTile assertion this test guards) is still
    // delegated to the test binding's handler.
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception.toString().contains('A RenderFlex overflowed')) {
        return;
      }
      originalOnError?.call(details);
    };
    addTearDown(() => FlutterError.onError = originalOnError);

    tester.view.physicalSize = const Size(1400, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const CompanyInfoScreen(),
      ),
    ));
    await settle(tester);

    expect(find.text('Company Information'), findsOneWidget);
    // Both tiles render (the pre-fix BoxDecoration backgrounds made
    // pumping this screen throw the ListTile assertion in debug builds).
    expect(find.byType(SwitchListTile), findsNWidgets(2));
    expect(find.text('Show QR Code on Invoices'), findsOneWidget);
    expect(find.text('Show Bank Details on Invoices'), findsOneWidget);

    final qrTile = find.ancestor(
        of: find.text('Show QR Code on Invoices'),
        matching: find.byType(SwitchListTile));
    expect(qrTile, findsOneWidget);
    final before = tester.widget<SwitchListTile>(qrTile).value;
    await tester.tap(qrTile);
    await tester.pump();
    expect(tester.widget<SwitchListTile>(qrTile).value, isNot(before));
  });
}
