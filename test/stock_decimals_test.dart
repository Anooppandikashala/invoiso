// Stock keeps up to 3 decimals: 10 kg - 0.4 kg = 9.6 kg (Issues.md #30).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/purchase_bill_service.dart';
import 'package:invoiso/database/report_service.dart';
import 'package:invoiso/database/return_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/models/purchase_bill_item.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/utils/formatters.dart';
import 'package:invoiso/utils/stock_qty.dart';
import 'package:invoiso/widgets/invoice_batch_picker.dart';
import 'package:invoiso/widgets/product_form.dart';

final _rice = Product(id: 'rice', name: 'Rice', description: '', price: 60,
    purchasePrice: 40, stock: 10, hsncode: '', tax_rate: 0, unit: 'kg');

Invoice _doc(String id, double qty, {String type = 'Invoice', String? against}) => Invoice(
    id: id,
    customer: Customer(id: 'c', name: 'C', email: '', phone: '', address: '', gstin: ''),
    items: [InvoiceItem(product: _rice, quantity: qty)],
    date: DateTime(2026, 12, 27), type: type, originalInvoiceId: against,
    creditSettlement: type == 'Credit Note' ? CreditSettlement.customerCredit : null);

void main() {
  late Database db;
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });
  Future<void> open() async {
    db = await databaseFactory.openDatabase(inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: DatabaseHelper().dbVersion,
          onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v),
        ));
    DatabaseHelper.setTestDatabase(db);
  }

  Future<void> close() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  }

  test('stockQty: 3 decimals, whole numbers stay whole', () {
    expect('${stockQty(0.1 + 0.2)}', '0.3');
    expect('${stockQty(10.0)}', '10');
    expect('${stockQty(-0.0004)}', '0');
    expect(stockQty(1.23456), 1.235);
    expect(parseStockQty(' 2.50 '), 2.5);
    expect('${parseStockQty('5.0')}', '5');
    for (final bad in ['', 'x', 'NaN', 'Infinity', '1,5']) {
      expect(parseStockQty(bad), isNull, reason: bad);
    }
  });

  for (final batches in [false, true]) {
    group(batches ? 'batch-wise' : 'plain stock', () {
      setUp(() async {
        await open();
        await ProductService.insertProduct(_rice);
        if (batches) await BatchService.enableMode();
      });
      tearDown(close);

      // Shown text, and the same total in the batches.
      Future<String> stock() async {
        final s = (await ProductService.getProductById('rice'))!.stock;
        if (batches) {
          final all = await BatchService.listForProduct('rice', includeDeleted: true);
          expect(stockQty(all.fold<num>(0, (a, b) => a + b.stock)), s);
        }
        return '$s';
      }

      test('sale, edit, return, void', () async {
        await InvoiceService.insertInvoice(_doc('i1', 0.4));
        expect(await stock(), '9.6');
        final inv = (await InvoiceService.getInvoiceById('i1'))!;
        inv.items.single.quantity = 1.25;
        await InvoiceService.updateInvoice(inv);
        expect(await stock(), '8.75');
        await ReturnService.createCreditNote(
            creditNote: _doc('cn1', 0.5, type: 'Credit Note', against: 'i1'));
        expect(await stock(), '9.25');
        await ReturnService.voidCreditNote('cn1');
        expect(await stock(), '8.75');
        await InvoiceService.declineInvoice('i1');
        expect(await stock(), '10');
        expect((await db.query('products')).single['stock'], isA<int>());
      });

      test('a 4th decimal: void gives back exactly what the sale took', () async {
        for (final qty in [0.0005, 1.2345, 0.0004]) {
          await InvoiceService.insertInvoice(_doc('i$qty', qty));
          await InvoiceService.declineInvoice('i$qty');
          expect(await stock(), '10', reason: '$qty');
        }
      });

      test('many small sales do not drift; sold to exactly 0', () async {
        for (var i = 0; i < 100; i++) {
          await InvoiceService.insertInvoice(_doc('i$i', 0.1));
        }
        expect(await stock(), '0');
        expect((await ProductService.getOutOfStockProducts()).single.id, 'rice');
      });

      test('purchase bill in and out; inventory report', () async {
        await PurchaseBillService.insertPurchaseBill(PurchaseBill(
            id: 'b1', supplierName: 'S', billDate: DateTime(2026, 12, 27), items: [
          PurchaseBillItem(productId: 'rice', productName: 'Rice', quantity: 2.375,
              costPerUnit: 40, taxRate: 0),
        ]));
        expect(await stock(), '12.375');
        final summary = await ReportService.getInventoryValuationSummary();
        expect('${summary.totalUnits}', '12.375');
        final rows = await ReportService.getInventoryValuationRows();
        expect(rows.single.stock, 12.375);
        expect(ReportService.exportInventoryValuationCsv(rows, summary), contains('12.375'));
        await PurchaseBillService.softDeletePurchaseBill('b1');
        expect(await stock(), '10');
      });
    });
  }

  test('a decimal line splits across batches', () {
    ProductBatch b(String id, num stock) =>
        ProductBatch(id: id, productId: 'rice', batchNumber: id, stock: stock);
    final a = b('a', 1.2), c = b('c', 5);
    final parts = splitAcrossBatches([a, c], 2.5, a, used: {'a': 0.1});
    expect([for (final p in parts) '${p.batch.id} ${p.qty}'], ['a 1.1', 'c 1.4']);
  });

  test('stock input: a prefilled negative stock can be edited', () {
    String edit(String from, String to) => AppFormatters.stockInput
        .fold(TextEditingValue(text: to),
            (v, f) => f.formatEditUpdate(TextEditingValue(text: from), v))
        .text;
    expect(edit('-2', '-25'), '25');
    expect(edit('-2', '-'), '');
    expect(edit('9.625', '9.6255'), '9.625');
  });

  testWidgets('product form: stock takes 3 decimals, the low-stock limit stays whole',
      (tester) async {
    await tester.runAsync(open);
    addTearDown(() => tester.runAsync(close));
    tester.view.physicalSize = const Size(1400, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: SingleChildScrollView(child: ProductForm())),
      ),
    ));
    for (var i = 0; i < 15; i++) {
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
      await tester.pump();
    }
    Future<String> type(String label, List<String> steps) async {
      final field = find.widgetWithText(TextFormField, label);
      for (final s in steps) {
        await tester.enterText(field, s);
      }
      return tester.widget<TextFormField>(field).controller!.text;
    }

    expect(await type('Stock', ['2.375', '2.3755']), '2.375');
    expect(await type('Low-stock limit', ['2.5']), '25');
  });
}
