// Batch-wise stock (BatchStockPlan.md) P7: rows behind the Near expiry /
// Batch stock reports and the dashboard expiry card.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/report_service.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/product_batch.dart';

Product _p(String id, {int stock = 0, bool unlimited = false, String type = 'product',
        double purchasePrice = 0}) =>
    Product(
        id: id, name: id, description: '', price: 100, stock: stock, hsncode: '',
        tax_rate: 0, unlimitedStock: unlimited, type: type, purchasePrice: purchasePrice);

void main() {
  late Database db;
  final today = DateTime(2026, 12, 22);
  String iso(int days) =>
      DateTime(2026, 12, 22 + days).toIso8601String().substring(0, 10);

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });
  setUp(() async {
    db = await databaseFactory.openDatabase(inMemoryDatabasePath,
        options: OpenDatabaseOptions(
            version: DatabaseHelper().dbVersion,
            onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v)));
    DatabaseHelper.setTestDatabase(db);
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  Future<void> batch(String product, String number, int stock,
      {String? expiry, double? cost}) async {
    final b = await BatchService.upsertByNumber(
        productId: product, batchNumber: number, expiryDate: expiry, purchaseCost: cost);
    if (stock != 0) await BatchService.addStock(b.id, stock);
  }

  test('mode off: no rows', () async {
    await ProductService.insertProduct(_p('vac', stock: 5));
    expect(await BatchService.batchStockRows(), isEmpty);
  });

  test('near expiry: yesterday expired, today and +30 in, +31 out; empty / undated out', () async {
    await ProductService.insertProduct(_p('vac', purchasePrice: 50));
    await BatchService.enableMode();
    await batch('vac', 'OLD', 1, expiry: iso(-1));
    await batch('vac', 'TODAY', 2, expiry: iso(0));
    await batch('vac', 'D30', 3, expiry: iso(30), cost: 80);
    await batch('vac', 'D31', 4, expiry: iso(31));
    await batch('vac', 'EMPTY', 0, expiry: iso(1));
    await batch('vac', 'NODATE', 5);
    final rows = await BatchService.batchStockRows();
    final near = BatchService.expiringWithin(rows, 30, today);
    expect(near.map((r) => r.batch.batchNumber), ['OLD', 'TODAY', 'D30']);
    expect(near.where((r) => r.batch.isExpired(today)).map((r) => r.batch.batchNumber), ['OLD']);
    // Null batch cost → product purchase price.
    expect(near.map((r) => r.value), [50, 100, 240]);
    expect(BatchService.expiringWithin(rows, 31, today).length, 4);
  });

  test('summary: negative batches in, totals equal product stock; untracked products out', () async {
    await ProductService.insertProduct(_p('vac'));
    await ProductService.insertProduct(_p('unl', stock: 9, unlimited: true));
    await ProductService.insertProduct(_p('svc', type: 'service'));
    await ProductService.insertProduct(_p('opt', stock: 4));
    await BatchService.enableMode();
    await BatchService.setTracking('opt', false);
    await batch('vac', 'A', 6, expiry: iso(10));
    await batch('vac', 'NEG', -2, expiry: iso(5));
    final rows = await BatchService.batchStockRows();
    expect(rows.map((r) => r.productName).toSet(), {'vac'});
    expect(rows.fold<int>(0, (s, r) => s + r.batch.stock),
        (await ProductService.getProductById('vac'))!.stock);
    expect(BatchService.expiringWithin(rows, 90, today).map((r) => r.batch.batchNumber), ['A']);
  });

  test('product added after the mode was turned on is included before any reconcile', () async {
    await BatchService.enableMode();
    await ProductService.insertProduct(_p('late', stock: 7));
    await ProductService.upsertProductMetadata(
        ProductMetadata(productId: 'late', batchNumber: 'L1', expiryDate: iso(3)));
    final rows = await BatchService.batchStockRows();
    expect(rows.single.batch.batchNumber, 'L1');
    expect(rows.single.batch.stock, 7);
    expect(BatchService.expiringWithin(rows, 30, today).single.batch.batchNumber, 'L1');
  });

  test('two loads at once never double stock (new product; changed stock)', () async {
    await BatchService.enableMode();
    await ProductService.insertProduct(_p('late', stock: 7));
    await Future.wait([BatchService.batchStockRows(), BatchService.batchStockRows()]);
    var batches = await BatchService.listForProduct('late');
    expect([batches.length, batches.single.stock], [1, 7]);
    expect((await ProductService.getProductById('late'))!.stock, 7);

    await db.update('products', {'stock': 10}, where: 'id = ?', whereArgs: ['late']);
    await Future.wait([BatchService.batchStockRows(), BatchService.batchStockRows()]);
    batches = await BatchService.listForProduct('late');
    expect(batches.fold<int>(0, (s, b) => s + b.stock), 10);
    expect((await ProductService.getProductById('late'))!.stock, 10);
  });

  test('near expiry sorted by expiry, not product name; labels keep exact days', () async {
    await ProductService.insertProduct(_p('Zinc'));
    await ProductService.insertProduct(_p('Amoxy'));
    await BatchService.enableMode();
    await batch('Amoxy', 'A1', 1, expiry: iso(20));
    await batch('Zinc', 'Z1', 1, expiry: iso(-5));
    final near = BatchService.expiringWithin(await BatchService.batchStockRows(), 30, today);
    expect(near.map((r) => r.productName), ['Zinc', 'Amoxy']);
    expect(ReportService.batchExpiryLabel('2027-03-31'), 'MAR/2027');
    expect(ReportService.batchExpiryLabel('2026-12-10'), '10/DEC/2026');
    expect(ReportService.batchExpiryLabel(null), '');
  });

  test('opening batch of a product with no cost still listed, value 0', () async {
    await ProductService.insertProduct(_p('vac', stock: 3));
    await BatchService.enableMode();
    final r = (await BatchService.batchStockRows()).single;
    expect([r.batch.batchNumber, r.value], [ProductBatch.openingNumber, 0]);
  });
}
