// Batch-wise stock (BatchStockPlan.md) P6: product Batches dialog service —
// adjust (logged), edit / add / delete, per-product opt-out, and product
// saves that never overwrite a batch-tracked product's stock.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/purchase_bill_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/models/purchase_bill_item.dart';

Product _p({int stock = 0, bool unlimited = false}) => Product(
    id: 'vac', name: 'PPR Vaccine', description: '', price: 230, stock: stock,
    hsncode: '', tax_rate: 0, unlimitedStock: unlimited);

void main() {
  late Database db;
  late String soon;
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
    await ProductService.insertProduct(_p());
    await BatchService.enableMode();
    final a = await BatchService.upsertByNumber(
        productId: 'vac', batchNumber: 'SOON', expiryDate: '2027-06-30', mrp: 280);
    await BatchService.addStock(a.id, 10);
    soon = a.id;
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  Future<int> total() async => (await ProductService.getProductById('vac'))!.stock;
  Future<int> sum() async =>
      (await BatchService.listForProduct('vac')).fold<int>(0, (s, b) => s + b.stock);

  test('adjust: stock set, adjustment row with no reference and the reason', () async {
    await BatchService.adjustBatch(soon, 7, reason: 'damaged');
    expect((await BatchService.getById(soon))!.stock, 7);
    expect(await total(), 7);
    final row = (await db.query('stock_transactions')).single;
    expect([row['transaction_type'], row['reference_id'], row['quantity_change'], row['notes'], row['batch_id']],
        ['adjustment', null, -3.0, 'damaged', soon]);
  });

  test('product save from a stale copy / CSV overwrite never writes stock', () async {
    final stale = (await ProductService.getProductById('vac'))!; // stock 10
    await BatchService.adjustBatch(soon, 4);
    await ProductService.updateProduct(stale..price = 240);
    expect(await total(), 4);
    expect((await ProductService.getProductById('vac'))!.price, 240);
    await ProductService.updateProduct(_p(stock: 999));
    expect(await total(), 4);
    expect(await sum(), 4);
  });

  test('unlimited on then off: stock is the batches again, no negative OPENING', () async {
    await ProductService.updateProduct(_p(unlimited: true));
    await ProductService.updateProduct(_p(stock: 0));
    expect(await total(), 10);
    expect(await BatchService.findByNumber('vac', 'OPENING'), isNull);
  });

  test('quick stock update of a tracked product lands in its batches', () async {
    await ProductService.updateProductStock('vac', 15);
    expect(await total(), 15);
    expect(await sum(), 15);
    expect((await BatchService.findByNumber('vac', 'OPENING'))!.stock, 5);
  });

  test('edit details: blank clears, duplicate number refused', () async {
    final b = (await BatchService.getById(soon))!;
    await BatchService.upsertByNumber(productId: 'vac', batchNumber: 'TAKEN');
    expect(await BatchService.updateBatch(ProductBatch(
        id: b.id, productId: 'vac', batchNumber: 'taken')), isFalse);
    expect(await BatchService.updateBatch(ProductBatch(
        id: b.id, productId: 'vac', batchNumber: 'SOON-2', salePrice: 250)), isTrue);
    final saved = (await BatchService.getById(soon))!;
    expect([saved.batchNumber, saved.expiryDate, saved.mrp, saved.salePrice],
        ['SOON-2', null, null, 250]);
    expect(saved.stock, 10);
  });

  test('renamed batch: re-save, delete and restore of its purchase bill stay in it', () async {
    await PurchaseBillService.insertPurchaseBill(PurchaseBill(
        id: 'b1', billDate: DateTime(2026, 12, 20), items: [
      PurchaseBillItem(productId: 'vac', productName: 'PPR Vaccine', quantity: 5,
          costPerUnit: 100, batchNumber: 'P1'),
    ]));
    final p1 = (await BatchService.findByNumber('vac', 'P1'))!;
    await BatchService.updateBatch(ProductBatch(id: p1.id, productId: 'vac', batchNumber: 'P1-FIXED'));
    await PurchaseBillService.updatePurchaseBill(
        (await PurchaseBillService.getPurchaseBillById('b1'))!);
    await PurchaseBillService.softDeletePurchaseBill('b1');
    await PurchaseBillService.restorePurchaseBill('b1');
    expect((await BatchService.getById(p1.id))!.stock, 5);
    expect(await BatchService.findByNumber('vac', 'P1'), isNull); // old name not recreated
    expect(await sum(), await total());
    // The bill still shows what was typed on it.
    final line = (await PurchaseBillService.getPurchaseBillById('b1'))!.items.single;
    expect([line.batchNumber, line.batchId], ['P1', p1.id]);
  });

  test('restore into a batch deleted meanwhile revives it', () async {
    await PurchaseBillService.insertPurchaseBill(PurchaseBill(
        id: 'b1', billDate: DateTime(2026, 12, 20), items: [
      PurchaseBillItem(productId: 'vac', productName: 'PPR Vaccine', quantity: 5,
          costPerUnit: 100, batchNumber: 'P1'),
    ]));
    final p1 = (await BatchService.findByNumber('vac', 'P1'))!;
    await PurchaseBillService.softDeletePurchaseBill('b1');
    expect(await BatchService.deleteBatch(p1.id), isTrue);
    await PurchaseBillService.restorePurchaseBill('b1');
    final b = (await BatchService.getById(p1.id))!;
    expect([b.deletedAt, b.stock], [null, 5]);
    expect(await sum(), await total());
  });

  test('blank-number bill line re-saved with a new rate leaves its batch\'s rate alone', () async {
    await PurchaseBillService.insertPurchaseBill(PurchaseBill(
        id: 'b1', billDate: DateTime(2026, 12, 20), items: [
      PurchaseBillItem(productId: 'vac', productName: 'PPR Vaccine', quantity: 5,
          costPerUnit: 100, salePrice: 150),
    ]));
    final bill = (await PurchaseBillService.getPurchaseBillById('b1'))!;
    final opening = (await BatchService.getById(bill.items.single.batchId!))!; // OPENING / oldest
    await BatchService.updateBatch(ProductBatch(id: opening.id, productId: 'vac',
        batchNumber: opening.batchNumber, salePrice: 199));
    bill.items.single
      ..salePrice = 175
      ..costPerUnit = 120;
    await PurchaseBillService.updatePurchaseBill(bill);
    final b = (await BatchService.getById(opening.id))!;
    expect([b.salePrice, b.stock], [199, opening.stock]);
  });

  test('corrections made in Batches survive re-save / delete / restore; a change on the bill applies', () async {
    await PurchaseBillService.insertPurchaseBill(PurchaseBill(
        id: 'b1', billDate: DateTime(2026, 12, 20), items: [
      PurchaseBillItem(productId: 'vac', productName: 'PPR Vaccine', quantity: 5,
          costPerUnit: 100, batchNumber: 'P1', expiryDate: '2027-01-31', salePrice: 150),
    ]));
    final p1 = (await BatchService.findByNumber('vac', 'P1'))!;
    await BatchService.updateBatch(ProductBatch(id: p1.id, productId: 'vac', batchNumber: 'P1',
        expiryDate: '2028-01-31', salePrice: 160, purchaseCost: p1.purchaseCost));
    await PurchaseBillService.updatePurchaseBill(
        (await PurchaseBillService.getPurchaseBillById('b1'))!);
    await PurchaseBillService.softDeletePurchaseBill('b1');
    await PurchaseBillService.restorePurchaseBill('b1');
    var b = (await BatchService.getById(p1.id))!;
    expect([b.expiryDate, b.salePrice, b.stock], ['2028-01-31', 160, 5]);

    final bill = (await PurchaseBillService.getPurchaseBillById('b1'))!;
    bill.items.single.mrp = 300; // changed on the bill itself
    await PurchaseBillService.updatePurchaseBill(bill);
    b = (await BatchService.getById(p1.id))!;
    expect([b.expiryDate, b.salePrice, b.mrp, b.stock], ['2028-01-31', 160, 300, 5]);
  });

  test('add batch with opening stock; taken number refused; delete only when empty', () async {
    expect(await BatchService.addBatch(
        ProductBatch(productId: 'vac', batchNumber: 'NEW', expiryDate: '2029-01-31'), 6), isTrue);
    expect(await BatchService.addBatch(ProductBatch(productId: 'vac', batchNumber: 'new'), 1), isFalse);
    final nb = (await BatchService.findByNumber('vac', 'NEW'))!;
    expect([nb.stock, nb.expiryDate], [6, '2029-01-31']);
    expect(await total(), 16);
    expect(await BatchService.deleteBatch(nb.id), isFalse);
    await BatchService.adjustBatch(nb.id, 0);
    expect(await BatchService.deleteBatch(nb.id), isTrue);
    expect(await BatchService.addBatch(ProductBatch(productId: 'vac', batchNumber: 'NEW'), 2), isTrue);
    expect((await BatchService.getById(nb.id))!.stock, 2); // the deleted one came back
  });

  test('opt out, sell, opt back in: batches add up to product stock', () async {
    await BatchService.setTracking('vac', false);
    expect(await BatchService.tracksProduct('vac'), isFalse);
    await InvoiceService.insertInvoice(Invoice(
        id: 'i1', date: DateTime(2026, 12, 22), type: 'Invoice',
        customer: Customer(id: 'c1', name: 'C1', email: '', phone: '', address: '', gstin: ''),
        items: [InvoiceItem(product: _p(stock: 10), quantity: 3)]));
    expect(await total(), 7);
    expect(await sum(), 10);
    await BatchService.setTracking('vac', true);
    expect(await sum(), 7);
    expect(await total(), 7);
  });

  test('batches export: every live batch with its product name', () async {
    await ProductService.insertProduct(Product(
        id: 'new', name: 'Amoxy', description: '', price: 1, stock: 4,
        hsncode: '', tax_rate: 0)); // no batch yet → OPENING seeded
    final rows = await BatchService.allBatchesForExport();
    expect(rows.map((r) => [r.$1, r.$2.batchNumber, r.$2.stock]), [
      ['Amoxy', 'OPENING', 4],
      ['PPR Vaccine', 'SOON', 10],
    ]);
  });

  test('deleting a product (or all products) removes its batches', () async {
    await ProductService.insertProduct(Product(
        id: 'amx', name: 'Amoxy', description: '', price: 50, stock: 4, hsncode: '', tax_rate: 0));
    await BatchService.reconcileAll();
    await ProductService.deleteProduct('vac');
    expect(await BatchService.listForProduct('vac', includeDeleted: true), isEmpty);
    expect(await BatchService.listForProduct('amx'), isNotEmpty);
    await ProductService.deleteAllProducts();
    expect(await db.query('product_batches'), isEmpty);
  });

  test('product deleted after a sale and a purchase: void and bill delete leave no batch behind', () async {
    await PurchaseBillService.insertPurchaseBill(PurchaseBill(
        id: 'b1', billDate: DateTime(2026, 12, 20), items: [
      PurchaseBillItem(productId: 'vac', productName: 'PPR Vaccine', quantity: 5,
          costPerUnit: 100, batchNumber: 'P1'),
    ]));
    await InvoiceService.insertInvoice(Invoice(
        id: 'i1', date: DateTime(2026, 12, 22), type: 'Invoice',
        customer: Customer(id: 'c1', name: 'C1', email: '', phone: '', address: '', gstin: ''),
        items: [InvoiceItem(product: _p(stock: 15), quantity: 3)]));
    await ProductService.deleteProduct('vac');
    await InvoiceService.declineInvoice('i1');
    await PurchaseBillService.softDeletePurchaseBill('b1');
    expect(await db.query('product_batches'), isEmpty);
  });
}
