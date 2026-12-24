// Batch-wise stock (BatchStockPlan.md) P6, Products screen edit dialog:
// stock is read-only while the product keeps batches (Batches button),
// editable again once "Keep batches for this product" is switched off.
// Same harness as
// product_csv_mrp_test.dart.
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
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/batch_stock_settings_provider.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/screens/product_management_screen_v2.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_product_batch_screen_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
    await DatabaseHelper().switchToFile('product_batch_screen.db');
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

  TextField stockField(WidgetTester tester) => tester.widget<TextField>(find.descendant(
      of: find.widgetWithText(TextFormField, 'Stock'), matching: find.byType(TextField)));

  testWidgets('edit dialog: stock locked while batches are kept, editable once switched off',
      (tester) async {
    await tester.runAsync(() async {
      await ProductService.insertProduct(Product(
          id: 'vac', name: 'PPR Vaccine', description: '', price: 230, stock: 10,
          hsncode: '', tax_rate: 0));
      await BatchService.enableMode(); // 10 → OPENING
    });
    tester.view.physicalSize = const Size(2400, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        batchStockModeProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        theme: ThemeData(materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ProductManagementScreenV2(user: admin)),
      ),
    ));
    await settle(tester);

    await tester.tap(find.byTooltip('Edit').first);
    await waitFor(tester, find.text('Total of the batches — change it in Batches'));
    expect(stockField(tester).readOnly, isTrue);

    await tester.ensureVisible(find.text('Batches'));
    await tester.pump();
    await tester.tap(find.text('Batches'));
    await waitFor(tester, find.text('OPENING'));
    await tester.tap(find.descendant(
        of: find.byType(AlertDialog), matching: find.byTooltip('More actions')).first); // dialog title menu
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400)); // menu opens
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.byType(CheckedPopupMenuItem<bool>));
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Stop keeping batches'));
    await settle(tester);
    await tester.tap(find.widgetWithText(TextButton, 'Close'));
    await settle(tester);

    expect(stockField(tester).readOnly, isFalse);
    expect(find.text('Total of the batches — change it in Batches'), findsNothing);
    expect(await tester.runAsync(() => BatchService.tracksProduct('vac')), isFalse);
  });

  testWidgets('edit dialog saves a batch product whose MRP is blank', (tester) async {
    await tester.runAsync(() async {
      await ProductService.insertProduct(Product(
          id: 'nomrp', name: 'Diluent', description: '', price: 100, stock: 5,
          hsncode: '', tax_rate: 0));
      await BatchService.reconcileProduct('nomrp');
    });
    tester.view.physicalSize = const Size(2400, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        batchStockModeProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        theme: ThemeData(materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ProductManagementScreenV2(user: admin)),
      ),
    ));
    await settle(tester);
    // The Edit button on Diluent's row (same height as its name).
    final rowY = tester.getCenter(find.text('Diluent').first).dy;
    await tester.tap(find.byTooltip('Edit').evaluate().map((e) => find.byWidget(e.widget))
        .firstWhere((f) => (tester.getCenter(f).dy - rowY).abs() < 20));
    await waitFor(tester, find.text('Save Changes'));
    expect(find.widgetWithText(TextFormField, 'MRP'), findsOneWidget);
    await tester.tap(find.text('Save Changes'));
    await settle(tester);
    expect(find.text('Enter valid price'), findsNothing);
    expect(find.text('Save Changes'), findsNothing); // dialog closed
    await tester.pump(const Duration(seconds: 10)); // snackbar timer
  });

  testWidgets('edit dialog: MRP set in Batches shows in the form and survives Save',
      (tester) async {
    await tester.runAsync(() async {
      await ProductService.insertProduct(Product(
          id: 'mrpref', name: 'Mrp Refresh', description: '', price: 100, stock: 5,
          hsncode: '', tax_rate: 0));
      await BatchService.reconcileProduct('mrpref'); // 5 → OPENING, no MRP
    });
    tester.view.physicalSize = const Size(2400, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        batchStockModeProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        theme: ThemeData(materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ProductManagementScreenV2(user: admin)),
      ),
    ));
    await settle(tester);
    final rowY = tester.getCenter(find.text('Mrp Refresh').first).dy;
    await tester.tap(find.byTooltip('Edit').evaluate().map((e) => find.byWidget(e.widget))
        .firstWhere((f) => (tester.getCenter(f).dy - rowY).abs() < 20));
    await waitFor(tester, find.text('Save Changes'));
    String mrpText() => tester.widget<TextField>(find.descendant(
        of: find.widgetWithText(TextFormField, 'MRP'), matching: find.byType(TextField))).controller!.text;
    expect(mrpText(), '');
    expect(find.textContaining('From the first-expiring batch with stock'), findsOneWidget);

    // As if edited in the Batches dialog: OPENING gets MRP 150.
    await tester.runAsync(() async {
      final b = (await BatchService.findByNumber('mrpref', 'OPENING'))!;
      await BatchService.updateBatch(ProductBatch(
          id: b.id, productId: 'mrpref', batchNumber: 'OPENING', mrp: 150));
    });
    await tester.ensureVisible(find.text('Batches'));
    await tester.pump();
    await tester.tap(find.text('Batches'));
    await waitFor(tester, find.text('OPENING'));
    await tester.tap(find.widgetWithText(TextButton, 'Close'));
    await settle(tester);
    expect(mrpText(), '150.0');

    await tester.tap(find.text('Save Changes'));
    await settle(tester);
    expect(find.text('Save Changes'), findsNothing);
    expect((await tester.runAsync(() => ProductService.getProductMetadata('mrpref')))!.mrp, 150);
    await tester.pump(const Duration(seconds: 10)); // snackbar timer
  });

  testWidgets('row Batches button opens the product\'s batches', (tester) async {
    tester.view.physicalSize = const Size(2400, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...sqliteRepositoryOverrides,
        batchStockModeProvider.overrideWith((ref) => true),
      ],
      child: MaterialApp(
        theme: ThemeData(materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ProductManagementScreenV2(user: admin)),
      ),
    ));
    await settle(tester);
    await tester.tap(find.byTooltip('Batches').first);
    await waitFor(tester, find.textContaining('Batches ·'));
    expect(find.textContaining('Batches ·'), findsOneWidget);
  });
}
