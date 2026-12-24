// Batch-wise stock (BatchStockPlan.md) P3: purchase lines with batch, dates,
// MRP, sale rate and % discount; stock moves per batch on save / edit /
// delete / restore; the latest purchase updates the product.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/purchase_bill_service.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/models/purchase_bill_item.dart';

PurchaseBillItem _line({
  String productId = 'vac',
  double qty = 500,
  double cost = 194,
  double discount = 13.7,
  String? batch = '66PPR26009',
  double? salePrice = 232.8,
}) =>
    PurchaseBillItem(
      productId: productId,
      productName: productId,
      quantity: qty,
      costPerUnit: cost,
      taxRate: 5,
      discountPercent: discount,
      batchNumber: batch,
      manufactureDate: '2026-04-30',
      expiryDate: '2028-03-31',
      mrp: 300,
      salePrice: salePrice,
    );

PurchaseBill _bill(String id, List<PurchaseBillItem> items, {bool draft = false}) =>
    PurchaseBill(
        id: id, supplierName: 'Supplier', billDate: DateTime(2026, 11, 30),
        items: items, isDraft: draft);

void main() {
  late Database db;
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });
  setUp(() async {
    db = await databaseFactory.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: DatabaseHelper().dbVersion,
        onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v),
      ),
    );
    DatabaseHelper.setTestDatabase(db);
    await ProductService.insertProduct(Product(
        id: 'vac', name: 'PPR Vaccine', description: '', price: 200, stock: 0,
        hsncode: '3002', tax_rate: 5));
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  Future<int> stock() async => (await ProductService.getProductById('vac'))!.stock;
  Future<int?> batchStock(String number) async =>
      (await BatchService.findByNumber('vac', number))?.stock;
  Future<void> expectInvariant() async => expect(await stock(),
      (await BatchService.listForProduct('vac', includeDeleted: true))
          .fold<int>(0, (a, b) => a + b.stock));

  test('% discount comes off before tax (matches the supplier bill)', () {
    final item = _line();
    expect(item.lineTotal, closeTo(83711.00, 0.001));
    expect(item.taxAmount, closeTo(4185.55, 0.001));
    expect(item.total, closeTo(87896.55, 0.001));
    expect(item.netCostPerUnit, closeTo(167.422, 0.001));
    expect(PurchaseBillItem.fromMap(item.toMap()).discountPercent, 13.7);
  });

  group('batch mode on', () {
    setUp(() => BatchService.enableMode());

    test('save: stock into the batch with its details; product follows the purchase', () async {
      final item = _line();
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [item]));

      final batch = (await BatchService.findByNumber('vac', '66PPR26009'))!;
      expect(batch.stock, 500);
      expect([batch.expiryDate, batch.manufactureDate], ['2028-03-31', '2026-04-30']);
      expect(batch.mrp, 300);
      expect(batch.salePrice, 232.8);
      expect(batch.purchaseCost, closeTo(167.422, 0.001));
      expect(await stock(), 500);

      final product = (await ProductService.getProductById('vac'))!;
      expect(product.price, 232.8);
      expect(product.purchasePrice, closeTo(167.422, 0.001));
      final meta = (await ProductService.getProductMetadata('vac'))!;
      expect([meta.batchNumber, meta.expiryDate, meta.mrp], ['66PPR26009', '2028-03-31', 300]);

      final saved = (await PurchaseBillService.getPurchaseBillById('b1'))!.items.single;
      expect(saved.batchId, batch.id);
      final ledger = (await db.query('stock_transactions')).single;
      expect(ledger['batch_id'], batch.id);
    });

    test('product that already had stock keeps it in OPENING', () async {
      await BatchService.disableMode();
      await ProductService.updateProductStock('vac', 50);
      await BatchService.enableMode();
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [_line(qty: 100)]));
      expect(await batchStock('OPENING'), 50);
      expect(await batchStock('66PPR26009'), 100);
      expect(await stock(), 150);
      await expectInvariant();
    });

    test('blank batch number goes to OPENING; free line (cost 0) still adds stock', () async {
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [
        _line(batch: null, qty: 5),
        _line(batch: 'FREE-1', cost: 0, discount: 0, qty: 500, salePrice: null),
      ]));
      expect(await batchStock('OPENING'), 5);
      expect(await batchStock('FREE-1'), 500);
      expect((await BatchService.findByNumber('vac', 'FREE-1'))!.purchaseCost, isNull);
      await expectInvariant();
    });

    test('paid + free line on one batch: batch and product keep the paid cost and rate', () async {
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [
        _line(),
        _line(cost: 0, discount: 0, qty: 50, salePrice: null),
      ]));
      final batch = (await BatchService.findByNumber('vac', '66PPR26009'))!;
      expect(batch.stock, 550);
      expect(batch.purchaseCost, closeTo(167.422, 0.001));
      final product = (await ProductService.getProductById('vac'))!;
      expect(product.purchasePrice, closeTo(167.422, 0.001));
      expect(product.price, 232.8);
    });

    test('product batch / expiry / MRP follow the next batch to sell', () async {
      Future<List<Object?>> details() async {
        final m = (await ProductService.getProductMetadata('vac'))!;
        return [m.batchNumber, m.expiryDate, m.mrp];
      }
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [_line(batch: 'LATE', qty: 5)]));
      expect(await details(), ['LATE', '2028-03-31', 300]);

      final soon = await BatchService.upsertByNumber(
          productId: 'vac', batchNumber: 'SOON', expiryDate: '2027-01-31', mrp: 280);
      await BatchService.addStock(soon.id, 3);
      expect(await details(), ['SOON', '2027-01-31', 280]); // earlier expiry sells first

      final edited = (await BatchService.getById(soon.id))!;
      await BatchService.updateBatch(ProductBatch(id: edited.id, productId: 'vac',
          batchNumber: 'SOON', expiryDate: '2027-01-31', mrp: 290));
      expect((await details())[2], 290); // Batches edit shows on the product

      await BatchService.addStock(soon.id, -3); // sold out
      expect(await details(), ['LATE', '2028-03-31', 300]);
      await BatchService.deleteBatch(soon.id);
      expect(await details(), ['LATE', '2028-03-31', 300]);
    });

    test('stale product details are fixed on load; a form save keeps the batch MRP', () async {
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [_line(batch: 'LATE', qty: 5)]));
      // Stock matches, details stale (e.g. saved before this rule, or a batch expired).
      await db.update('product_metadata', {'batch_number': 'OLD', 'mrp': 1.0},
          where: 'product_id = ?', whereArgs: ['vac']);
      await BatchService.batchStockRows(); // dashboard / reports load
      var m = (await ProductService.getProductMetadata('vac'))!;
      expect([m.batchNumber, m.mrp], ['LATE', 300]);

      // The product form saves what it showed (here a stale MRP): batch wins.
      await ProductService.upsertProductMetadata(
          ProductMetadata(productId: 'vac', batchNumber: 'LATE', mrp: 5, notes: 'kept'));
      m = (await ProductService.getProductMetadata('vac'))!;
      expect([m.mrp, m.notes], [300, 'kept']);
    });

    test('a bill with only a free line keeps the product purchase price; prefill skips it', () async {
      await db.update('products', {'purchase_price': 80.0}, where: 'id = ?', whereArgs: ['vac']);
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [
        _line(batch: 'FREE-1', cost: 0, discount: 0, qty: 5, salePrice: null),
      ]));
      final product = (await ProductService.getProductById('vac'))!;
      expect(product.purchasePrice, 80);
      expect(product.lastPurchaseDate, isNotNull);
      expect(await PurchaseBillService.getLatestPurchaseLine('vac'), isNull);

      // A later paid bill still sets it; a newer free-only bill doesn't undo that.
      await PurchaseBillService.insertPurchaseBill(_bill('b2', [_line()]));
      expect((await ProductService.getProductById('vac'))!.purchasePrice, closeTo(167.422, 0.001));
      await PurchaseBillService.insertPurchaseBill(_bill('b3', [
        _line(batch: 'FREE-2', cost: 0, discount: 0, qty: 5, salePrice: null),
      ]));
      expect((await ProductService.getProductById('vac'))!.purchasePrice, closeTo(167.422, 0.001));
      expect((await PurchaseBillService.getLatestPurchaseLine('vac'))!.costPerUnit, greaterThan(0));
    });

    test('saved bill totals include the discount', () async {
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [_line()]));
      final row = (await db.query('purchase_bills')).single;
      expect(row['subtotal'] as double, closeTo(83711.00, 0.001));
      expect(row['tax_amount'] as double, closeTo(4185.55, 0.001));
      expect(row['total_amount'] as double, closeTo(87896.55, 0.001));
    });

    test('price set by hand survives deleting / restoring / re-saving an older bill', () async {
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [_line()]));
      await db.update('products', {'price': 250}, where: "id = 'vac'"); // by hand
      final bill = (await PurchaseBillService.getPurchaseBillById('b1'))!;
      await PurchaseBillService.updatePurchaseBill(bill); // nothing changed
      expect((await ProductService.getProductById('vac'))!.price, 250);
      await PurchaseBillService.softDeletePurchaseBill('b1');
      await PurchaseBillService.restorePurchaseBill('b1');
      expect((await ProductService.getProductById('vac'))!.price, 250);

      final again = (await PurchaseBillService.getPurchaseBillById('b1'))!;
      again.items.single.salePrice = 240; // changed on the bill → applies
      await PurchaseBillService.updatePurchaseBill(again);
      expect((await ProductService.getProductById('vac'))!.price, 240);
    });

    test('pre-batch bill of a product seeded from its batch number reverses from that batch', () async {
      await BatchService.disableMode();
      await db.insert('product_metadata', {'product_id': 'vac', 'batch_number': 'B-1'});
      await PurchaseBillService.insertPurchaseBill(_bill('old', [_line(batch: null, qty: 30)]));
      await BatchService.enableMode(); // 30 → B-1
      await PurchaseBillService.softDeletePurchaseBill('old');
      expect(await batchStock('B-1'), 0);
      expect(await batchStock('OPENING'), isNull);
      await expectInvariant();
    });

    test('services are never batch-tracked', () async {
      await ProductService.insertProduct(Product(
          id: 'svc', name: 'Visit', description: '', price: 100, stock: 5,
          hsncode: '', tax_rate: 0, type: 'service'));
      await BatchService.enableMode();
      expect(await BatchService.tracksProduct('svc'), isFalse);
      expect(await BatchService.listForProduct('svc'), isEmpty);
    });

    test('edit: qty and batch changes move stock between batches', () async {
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [_line()]));
      final bill = (await PurchaseBillService.getPurchaseBillById('b1'))!;
      bill.items.single.quantity = 400;
      await PurchaseBillService.updatePurchaseBill(bill);
      expect(await batchStock('66PPR26009'), 400);

      final again = (await PurchaseBillService.getPurchaseBillById('b1'))!;
      again.items.single.batchNumber = 'NEW-2';
      await PurchaseBillService.updatePurchaseBill(again);
      expect(await batchStock('66PPR26009'), 0);
      expect(await batchStock('NEW-2'), 400);
      expect(await stock(), 400);
      await expectInvariant();
    });

    test('delete takes the stock out of the batch, restore puts it back', () async {
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [_line()]));
      await PurchaseBillService.softDeletePurchaseBill('b1');
      expect(await batchStock('66PPR26009'), 0);
      expect(await stock(), 0);
      await PurchaseBillService.restorePurchaseBill('b1');
      expect(await batchStock('66PPR26009'), 500);
      await expectInvariant();
    });

    test('draft moves no stock; finalising it does', () async {
      await PurchaseBillService.insertPurchaseBill(_bill('b1', [_line()], draft: true));
      expect(await batchStock('66PPR26009'), isNull);
      final bill = (await PurchaseBillService.getPurchaseBillById('b1'))!;
      await PurchaseBillService.updatePurchaseBill(_bill('b1', bill.items));
      expect(await batchStock('66PPR26009'), 500);
    });

    test('bill from before batch mode: deleting it takes stock from OPENING', () async {
      await BatchService.disableMode();
      await PurchaseBillService.insertPurchaseBill(_bill('old', [_line(batch: null, qty: 30)]));
      await BatchService.enableMode(); // 30 → OPENING
      await PurchaseBillService.softDeletePurchaseBill('old');
      expect(await batchStock('OPENING'), 0);
      expect(await stock(), 0);
      await expectInvariant();
    });
  });

  test('batch mode off: purchases move products.stock only, as before', () async {
    await PurchaseBillService.insertPurchaseBill(_bill('b1', [_line()]));
    expect(await stock(), 500);
    expect((await ProductService.getProductById('vac'))!.price, 200); // sale rate ignored
    expect(await db.query('product_batches'), isEmpty);
    expect((await db.query('stock_transactions')).single['batch_id'], isNull);
  });
}
