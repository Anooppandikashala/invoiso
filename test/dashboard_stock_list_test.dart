// Dashboard stock alerts: 5 products, "View all" opens the full list in pages.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/dashboard_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  var dbNo = 0;

  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_dashboard_stock_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
  });
  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 30)));
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> open(WidgetTester tester, String layout, {int out = 0, int low = 0}) async {
    await tester.runAsync(() async {
      await (FontLoader('Real')
            ..addFont(File('assets/fonts/Inter-Regular.ttf').readAsBytes().then(ByteData.sublistView)))
          .load();
      await DatabaseHelper().switchToFile('stock_${dbNo++}.db');
      await SqliteSettingsRepository().setSetting(SettingKey.dashboardLayout, layout);
      Future<void> add(String name, int stock) => ProductService.insertProduct(Product(
          id: name, name: name, description: '', price: 10, stock: stock, hsncode: '', tax_rate: 0));
      for (var i = 10; i < 10 + out; i++) {
        await add('Out $i', 0);
      }
      for (var i = 10; i < 10 + low; i++) {
        await add('Low $i', 3);
      }
    });
    tester.view.physicalSize = const Size(1366, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        theme: ThemeData(fontFamily: 'Real'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: DashboardHome(
                onEditInvoice: (_) {},
                onCloneInvoice: (_, __) {},
                user: User(id: 'u1', username: 'admin', password: '', userType: 'admin'))),
      ),
    ));
    await settle(tester);
  }

  Finder viewAll() => find.descendant(
      of: find.byType(Align), matching: find.widgetWithText(TextButton, 'View all'));
  final dialog = find.byType(AlertDialog);
  Finder inDialog(Finder f) => find.descendant(of: dialog, matching: f);

  for (final layout in ['default', 'classic', 'simple', 'bento']) {
    testWidgets('$layout: 5 rows and View all, for out of stock and low stock', (tester) async {
      await open(tester, layout, out: 6, low: 6);
      for (final kind in ['Out', 'Low']) {
        expect(find.text('$kind 14'), findsOneWidget);
        expect(find.text('$kind 15'), findsNothing);
      }
      expect(viewAll(), findsNWidgets(2));

      await tester.tap(viewAll().last);
      await tester.pumpAndSettle();
      expect(inDialog(find.text('Low Stock (6)')), findsOneWidget);
    });
  }

  testWidgets('5 products: no View all', (tester) async {
    await open(tester, 'default', out: 5);
    expect(find.text('Out 14'), findsOneWidget);
    expect(viewAll(), findsNothing);
  });

  testWidgets('dialog: pages of 10; a restocked product leaves the list', (tester) async {
    await open(tester, 'default', out: 21);
    await tester.tap(viewAll());
    await tester.pumpAndSettle();
    expect(inDialog(find.text('Out of Stock (21)')), findsOneWidget);
    expect(inDialog(find.text('Page 1 of 3')), findsOneWidget);
    expect(inDialog(find.text('Out 10')), findsOneWidget);
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    expect(inDialog(find.text('Out 30')), findsOneWidget);
    expect(inDialog(find.text('Out 29')), findsNothing);
    expect(tester.widget<TextButton>(find.ancestor(
        of: find.text('Next'), matching: find.bySubtype<TextButton>())).onPressed, isNull);

    // The last page has one product: restocking it goes back to page 2.
    await tester.tap(inDialog(find.byIcon(Icons.add_box_outlined)));
    await settle(tester);
    await tester.enterText(find.byType(TextField), '40');
    await tester.tap(find.text('Update'));
    await settle(tester);
    expect(find.text('Out of Stock (20)'), findsOneWidget);
    expect(find.text('Page 2 of 2'), findsOneWidget);
    expect(find.text('Out 30'), findsNothing);
    expect((await tester.runAsync(() => ProductService.getProductById('Out 30')))!.stock, 40);
  });
}
