// Settings → Product Details: renders its tiles without the Flutter
// "ListTile background color or ink splashes may be invisible" assertion
// (the _tile() Container used to carry a BoxDecoration background color),
// and toggling + saving a column persists it.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/settings/product_columns_settings_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  final repo = SqliteSettingsRepository();

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_product_columns_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('product_columns_test.db');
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

  testWidgets('renders tiles and toggles + saves a column', (tester) async {
    tester.view.physicalSize = const Size(1400, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ProductColumnsSettingsScreen(),
      ),
    ));
    await settle(tester);

    expect(find.text('Customize Product Details'), findsOneWidget);
    // Tiles render (the pre-fix BoxDecoration background made pumping
    // this screen throw the ListTile assertion in debug builds).
    expect(find.byType(SwitchListTile), findsWidgets);

    final stock = find.ancestor(
        of: find.text('Stock'), matching: find.byType(SwitchListTile));
    expect(stock, findsOneWidget);
    expect(tester.widget<SwitchListTile>(stock).value, isTrue);
    await tester.tap(stock);
    await tester.pump();
    expect(tester.widget<SwitchListTile>(stock).value, isFalse);

    await tester.tap(find.text('Save'));
    await settle(tester);
    final saved = await tester.runAsync(() => repo.getProductColumnsConfig());
    expect(saved?.stock, isFalse);
    expect(find.text('Product columns saved.'), findsOneWidget);
  });
}
