// Batch-wise stock (BatchStockPlan.md) P6: product Batches dialog — adjust
// stock from the dialog (logged), view-only for a stock-locked user, cost
// hidden when purchase price is restricted, add a batch with opening stock.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/widgets/product_batches_dialog.dart';

void main() {
  late Database db;
  final product = Product(
      id: 'vac', name: 'PPR Vaccine', description: '', price: 230, stock: 0,
      hsncode: '', tax_rate: 0);

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
      await tester.pump();
    }
  }

  // Never read the DB while the dialog's save transaction runs (deadlock
  // under load) — wait for the list to show the result first.
  Future<void> waitFor(WidgetTester tester, Finder finder) async {
    for (var i = 0; i < 50 && finder.evaluate().isEmpty; i++) {
      await settle(tester);
    }
  }

  Future<String> open(WidgetTester tester,
      {bool canEdit = true, bool showCost = true, int soonStock = 10,
      Future<void> Function()? more}) async {
    final id = (await tester.runAsync(() async {
      db = await databaseFactory.openDatabase(inMemoryDatabasePath,
          options: OpenDatabaseOptions(
              version: DatabaseHelper().dbVersion,
              onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v)));
      DatabaseHelper.setTestDatabase(db);
      await ProductService.insertProduct(product);
      await BatchService.enableMode();
      final b = await BatchService.upsertByNumber(
          productId: 'vac', batchNumber: 'SOON', expiryDate: '2027-06-30', purchaseCost: 167.42);
      if (soonStock != 0) await BatchService.addStock(b.id, soonStock);
      await more?.call();
      return b.id;
    }))!;
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showProductBatchesDialog(context,
                  product: product, currencySymbol: '₹', canEdit: canEdit, showCost: showCost),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await settle(tester);
    return id;
  }

  testWidgets('adjust from the dialog: stock set, logged with the reason', (tester) async {
    final id = await open(tester);
    expect(find.text('SOON'), findsOneWidget);
    expect(find.text('₹167.42'), findsOneWidget); // Cost/unit column
    await tester.tap(find.byTooltip('Adjust stock'));
    await settle(tester);
    await tester.enterText(find.widgetWithText(TextField, 'New stock'), '7');
    await tester.enterText(find.widgetWithText(TextField, 'Reason (optional)'), 'damaged');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await waitFor(tester, find.text('Stock: 7'));
    await tester.runAsync(() async {
      expect((await BatchService.getById(id))!.stock, 7);
      expect((await ProductService.getProductById('vac'))!.stock, 7);
      final row = (await db.query('stock_transactions')).single;
      expect([row['transaction_type'], row['notes']], ['adjustment', 'damaged']);
    });
    expect(find.text('Stock: 7'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1)); // delayed field disposal
  });

  testWidgets('add batch with opening stock', (tester) async {
    await open(tester);
    await tester.tap(find.text('Add batch'));
    await settle(tester);
    await tester.enterText(find.widgetWithText(TextFormField, 'Batch Number'), 'NEW-1');
    await tester.enterText(find.widgetWithText(TextFormField, 'Opening stock'), '4');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await waitFor(tester, find.descendant(of: find.byType(ListView), matching: find.text('NEW-1')));
    await tester.runAsync(() async {
      expect((await BatchService.findByNumber('vac', 'NEW-1'))!.stock, 4);
      expect((await ProductService.getProductById('vac'))!.stock, 14);
    });
    expect(find.text('NEW-1'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1)); // delayed field disposal
  });

  testWidgets('stock-locked user: view only; restricted cost hidden', (tester) async {
    await open(tester, canEdit: false, showCost: false);
    expect(find.text('SOON'), findsOneWidget);
    expect(find.byTooltip('Adjust stock'), findsNothing);
    expect(find.text('Add batch'), findsNothing);
    expect(find.text('Cost/unit'), findsNothing);
    expect(find.byTooltip('More actions'), findsNothing); // no Keep batches menu, no row menus
  });

  Finder inList(String text) =>
      find.descendant(of: find.byType(ListView), matching: find.text(text));

  testWidgets('sold-out batches hidden by default; search finds one', (tester) async {
    await open(tester, more: () async {
      await BatchService.upsertByNumber(productId: 'vac', batchNumber: 'GONE-7');
    });
    expect(inList('SOON'), findsOneWidget);
    expect(inList('GONE-7'), findsNothing);
    expect(find.text('All (2)'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Search batch number'), 'gone');
    await tester.pump();
    expect(inList('GONE-7'), findsOneWidget);
    expect(inList('SOON'), findsNothing);
    await tester.enterText(find.widgetWithText(TextField, 'Search batch number'), 'zzz');
    await tester.pump();
    expect(find.text('No batch matches.'), findsOneWidget);
  });

  testWidgets('product with no stock in any batch opens on All', (tester) async {
    await open(tester, soonStock: 0);
    expect(inList('SOON'), findsOneWidget);
  });

  testWidgets('a new batch with 0 opening stock is shown', (tester) async {
    await open(tester);
    await tester.tap(find.text('Add batch'));
    await settle(tester);
    await tester.enterText(find.widgetWithText(TextFormField, 'Batch Number'), 'ZERO-1');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await waitFor(tester, inList('ZERO-1'));
    expect(inList('ZERO-1'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1)); // delayed field disposal
  });

  testWidgets('Keep batches is in the menu; turning it off asks first', (tester) async {
    await open(tester);
    Future<void> pickMenu() async {
      await tester.tap(find.descendant(
        of: find.byType(AlertDialog), matching: find.byTooltip('More actions')).first); // title menu
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400)); // menu opens
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(find.byType(CheckedPopupMenuItem<bool>));
      await settle(tester);
    }
    await pickMenu();
    expect(find.text('Stop keeping batches for this product?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await settle(tester);
    expect(await tester.runAsync(() => BatchService.isTrackingOn('vac')), isTrue);

    await pickMenu();
    await tester.tap(find.widgetWithText(FilledButton, 'Stop keeping batches'));
    await waitFor(tester, find.textContaining("Batches aren't kept"));
    expect(await tester.runAsync(() => BatchService.isTrackingOn('vac')), isFalse);
    await tester.tap(find.widgetWithText(FilledButton, 'Keep batches'));
    await waitFor(tester, inList('SOON'));
    expect(await tester.runAsync(() => BatchService.isTrackingOn('vac')), isTrue);
  });

  testWidgets('150 batches: only the visible rows are built', (tester) async {
    await open(tester, more: () async {
      for (var i = 0; i < 150; i++) {
        final b = await BatchService.upsertByNumber(productId: 'vac', batchNumber: 'N-$i');
        await BatchService.addStock(b.id, 1);
      }
    });
    expect(find.text('All (151)'), findsOneWidget);
    final rows = find.byWidgetPredicate(
        (w) => w.key is ValueKey && '${(w.key as ValueKey).value}'.startsWith('batch-row-'));
    expect(rows.evaluate().length, lessThan(30));
  });
}
