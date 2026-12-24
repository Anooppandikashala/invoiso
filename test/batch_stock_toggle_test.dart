// Settings → Accessibility → Batch-wise Stock toggle (BatchStockPlan.md P2):
// asks first, then moves product stock into batches; Cancel changes nothing.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/providers/batch_stock_settings_provider.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/screens/settings/accessibility_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_batch_toggle_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('batch_toggle_test.db');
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

  testWidgets('Cancel keeps it off; Turn on seeds batches and flips the provider',
      (tester) async {
    await tester.runAsync(() => ProductService.insertProduct(Product(
        id: 'vac', name: 'Vaccine', description: '', price: 230, stock: 40,
        hsncode: '', tax_rate: 5)));
    tester.view.physicalSize = const Size(1400, 2600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(overrides: sqliteRepositoryOverrides);
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const AccessibilityScreen(),
      ),
    ));
    await settle(tester);

    final toggle = find.widgetWithText(SwitchListTile, 'Batch-wise Stock');
    expect(toggle, findsOneWidget);

    await tester.tap(toggle);
    await settle(tester);
    expect(find.text('Turn on batch-wise stock?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await settle(tester);
    expect(container.read(batchStockModeProvider), isFalse);
    expect(await tester.runAsync(BatchService.isModeOn), isFalse);

    await tester.tap(toggle);
    await settle(tester);
    await tester.tap(find.text('Turn on'));
    await settle(tester);
    expect(container.read(batchStockModeProvider), isTrue);
    expect(await tester.runAsync(BatchService.isModeOn), isTrue);
    expect(find.text('Batch-wise stock is on for 1 product'), findsOneWidget);
    final batches = await tester.runAsync(() => BatchService.listForProduct('vac'));
    expect(batches!.single.stock, 40);

    await tester.tap(toggle);
    await settle(tester);
    expect(container.read(batchStockModeProvider), isFalse);
    expect(await tester.runAsync(BatchService.isModeOn), isFalse);
  });
}
