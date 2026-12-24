// Batch-wise stock (BatchStockPlan.md) P3: purchase add-product dialog shows
// batch fields in batch mode (batch number required, Auto fills one) and a
// discount %; saving puts the stock into that batch.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/purchase_bill_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/models/purchase_bill_item.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/screens/purchase_bill_management_screen.dart';

void main() {
  late Database db;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> open(WidgetTester tester,
      {required bool batchMode, Future<void> Function()? before}) async {
    await tester.runAsync(() async {
      db = await databaseFactory.openDatabase(inMemoryDatabasePath,
          options: OpenDatabaseOptions(
            version: DatabaseHelper().dbVersion,
            onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v),
          ));
      DatabaseHelper.setTestDatabase(db);
      await ProductService.insertProduct(Product(
          id: 'vac', name: 'PPR Vaccine', description: '', price: 200, stock: 0,
          hsncode: '3002', tax_rate: 5));
      if (batchMode) await BatchService.enableMode();
      if (before != null) await before();
    });
    addTearDown(() async {
      DatabaseHelper.setTestDatabase(null);
      await tester.runAsync(db.close);
    });
    tester.view.physicalSize = const Size(1600, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: PurchaseBillManagementScreen(
                user: User(id: 'u', username: 'admin', password: '', userType: 'admin'))),
      ),
    ));
    await settle(tester);
    await tester.tap(find.text('New Purchase Bill').first);
    await settle(tester);
    await tester.tap(find.text('Walk-in Supplier'));
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextFormField, 'Supplier *'), 'Ravi Traders');
    await tester.enterText(
        find.widgetWithText(TextField, 'Search products to add...'), 'PPR');
    await settle(tester);
    await tester.tap(find.text('PPR Vaccine').last);
    await settle(tester);
  }

  testWidgets('batch mode: batch number required, Auto fills it, stock goes to the batch',
      (tester) async {
    await open(tester, batchMode: true);
    expect(find.widgetWithText(TextFormField, 'Batch Number'), findsOneWidget);
    expect(find.text('Sale rate (PTR)'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await settle(tester);
    expect(find.text('Enter a batch number'), findsOneWidget);

    await tester.tap(find.byTooltip('Generate a batch number'));
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextFormField, 'MRP'), '300');
    await tester.enterText(find.widgetWithText(TextFormField, 'Discount %'), '10');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await settle(tester);
    expect(find.textContaining('B-'), findsWidgets); // batch shown on the line

    await tester.tap(find.text('Save Purchase Bill'));
    await settle(tester);
    final batches = (await tester.runAsync(() => BatchService.listForProduct('vac')))!;
    expect(batches.single.batchNumber, startsWith('B-'));
    expect(batches.single.stock, 1);
    expect(batches.single.mrp, 300);
    expect(batches.single.purchaseCost, closeTo(180, 0.001)); // 200 less 10%
  });

  testWidgets('batch mode off: no batch fields, discount still there', (tester) async {
    await open(tester, batchMode: false);
    expect(find.widgetWithText(TextFormField, 'Batch Number'), findsNothing);
    expect(find.widgetWithText(TextFormField, 'Discount %'), findsOneWidget);
  });

  testWidgets('month picker: MAR 2028 is saved as the month end', (tester) async {
    await open(tester, batchMode: true);
    await tester.tap(find.byTooltip('Generate a batch number'));
    await tester.tap(find.widgetWithText(InputDecorator, 'Expiry Date'));
    await settle(tester);
    for (var y = DateTime.now().year; y < 2028; y++) {
      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pump();
    }
    expect(find.text('2028'), findsOneWidget);
    await tester.tap(find.text('MAR'));
    await settle(tester);
    expect(find.text('MAR/2028'), findsOneWidget);
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await settle(tester);
    await tester.tap(find.text('Save Purchase Bill'));
    await settle(tester);
    final batch = (await tester.runAsync(() => BatchService.listForProduct('vac')))!.single;
    expect(batch.expiryDate, '2028-03-31');
  });

  testWidgets('cost and discount prefill from the last purchase (not the net cost)', (tester) async {
    await open(tester, batchMode: false, before: () => PurchaseBillService.insertPurchaseBill(
        PurchaseBill(id: 'old', billDate: DateTime(2026, 11, 30), items: [
          PurchaseBillItem(productId: 'vac', productName: 'PPR Vaccine', quantity: 500,
              costPerUnit: 194, discountPercent: 13.7),
        ])));
    expect(find.widgetWithText(TextFormField, '194.00'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, '13.7'), findsOneWidget);
  });
}
