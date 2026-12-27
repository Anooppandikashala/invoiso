// Markup % (MarkupPlan.md) on the Products screen's edit dialog, and its switch in
// Settings → Accessibility. Same harness as product_batch_screen_test.dart.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/settings_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/markup_settings_provider.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/screens/product_management_screen_v2.dart';
import 'package:invoiso/screens/settings/accessibility_screen.dart';
import 'package:invoiso/screens/settings/invoice_settings_screen_v2.dart';
import 'package:invoiso/widgets/markup_field.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_product_markup_screen_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('product_markup_screen.db');
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  final admin = User(id: 'u1', username: 'admin', password: '', userType: 'admin');

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 40)));
      await tester.pump();
    }
  }

  Future<void> waitFor(WidgetTester tester, Finder finder) async {
    for (var i = 0; i < 50 && finder.evaluate().isEmpty; i++) {
      await settle(tester);
    }
  }

  Widget app(Widget home, {bool markup = false}) => ProviderScope(
        overrides: [
          ...sqliteRepositoryOverrides,
          markupEnabledProvider.overrideWith((ref) => markup),
        ],
        child: MaterialApp(
          theme: ThemeData(materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      );

  final markupInput =
      find.descendant(of: find.byType(MarkupField), matching: find.byType(TextField));

  testWidgets('edit dialog: shows the markup; a cost edit keeps the sale price, a typed markup sets it',
      (tester) async {
    await tester.runAsync(() => ProductService.insertProduct(Product(
        id: 'pen', name: 'Blue Pen', description: '', price: 125, purchasePrice: 100,
        stock: 5, hsncode: '', tax_rate: 0)));
    tester.view.physicalSize = const Size(2400, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
        app(Scaffold(body: ProductManagementScreenV2(user: admin)), markup: true));
    await settle(tester);
    final rowY = tester.getCenter(find.text('Blue Pen').first).dy;
    await tester.tap(find.byTooltip('Edit').evaluate().map((e) => find.byWidget(e.widget))
        .firstWhere((f) => (tester.getCenter(f).dy - rowY).abs() < 20));
    await waitFor(tester, find.text('Save Changes'));
    String text(Finder f) => tester.widget<TextField>(f).controller!.text;
    Finder input(String label) => find.descendant(
        of: find.widgetWithText(TextFormField, label), matching: find.byType(TextField));
    expect(text(markupInput), '25');

    // A 3rd decimal is ignored, not clearing the field.
    for (final label in ['Price', 'Purchase Price', 'Tax Rate (%)']) {
      final before = text(input(label));
      await tester.enterText(input(label), '12.345');
      expect(text(input(label)), before, reason: label);
    }

    await tester.enterText(input('Purchase Price'), '110');
    expect(text(input('Price')), '125.0');
    expect(text(markupInput), '13.64');
    await tester.enterText(markupInput, '50');
    expect(text(input('Price')), '165.00');

    await tester.tap(find.text('Save Changes'));
    Product? saved;
    for (var i = 0; i < 50 && saved?.price != 165; i++) {
      await settle(tester);
      saved = await tester.runAsync<Product?>(() => ProductService.getProductById('pen'));
    }
    expect(saved!.price, 165);
    expect(saved.purchasePrice, 110);
    await tester.pump(const Duration(seconds: 1)); // the dialog frees its controllers
  });

  testWidgets('Invoice Settings frees its text controllers when closed', (tester) async {
    tester.view.physicalSize = const Size(1600, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app(const Scaffold(body: InvoiceSettingsScreenV2())));
    await settle(tester);
    final controllers = [
      for (final f in tester.widgetList<TextField>(find.byType(TextField))) f.controller!,
    ];
    expect(controllers, isNotEmpty);
    await tester.pumpWidget(const SizedBox());
    await settle(tester);
    expect(tester.takeException(), isNull);
    for (final c in controllers) {
      expect(() => c.addListener(() {}), throwsFlutterError); // disposed
    }
  });

  testWidgets('Accessibility switch is off by default and is saved', (tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app(const AccessibilityScreen()));
    await settle(tester);
    final tile = find.widgetWithText(SwitchListTile, 'Cost & Markup');
    expect(tester.widget<SwitchListTile>(tile).value, isFalse);
    await tester.ensureVisible(tile);
    await tester.tap(tile);
    await settle(tester);
    expect(tester.widget<SwitchListTile>(tile).value, isTrue);
    expect(
        await tester.runAsync(() => SettingsService.getSetting(SettingKey.markupEnabled)),
        'true');
  });
}
