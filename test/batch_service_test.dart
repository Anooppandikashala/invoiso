// Batch-wise stock (BatchStockPlan.md) Phase 1: product_batches service,
// FEFO order, products.stock = SUM(batch stock), batch ids on lines.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/models/purchase_bill_item.dart';
import 'package:invoiso/models/stock_transaction.dart';

final _product = Product(
    id: 'p1', name: 'PPR Vaccine', description: '', price: 230, stock: 0,
    hsncode: '3002', tax_rate: 5);

ProductBatch _b(String number, String? expiry, DateTime created, {int stock = 5}) =>
    ProductBatch(productId: 'p1', batchNumber: number, expiryDate: expiry,
        createdAt: created, stock: stock);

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
    await ProductService.insertProduct(_product);
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  Future<int> productStock() async => (await db.query('products',
          columns: ['stock'], where: 'id = ?', whereArgs: ['p1']))
      .single['stock'] as int;

  Future<int> batchSum() async => (await db.rawQuery(
          'SELECT COALESCE(SUM(stock), 0) AS s FROM product_batches WHERE product_id = ?',
          ['p1']))
      .single['s'] as int;

  Future<void> expectInvariant() async =>
      expect(await productStock(), await batchSum());

  test('FEFO: in stock by earliest expiry, then undated, then empty, then expired; ties oldest first', () {
    final today = DateTime(2026, 12, 22);
    final sorted = BatchService.fefoSort([
      _b('UNDATED', null, DateTime(2026, 1, 1)),
      _b('EXPIRED', '2026-11-30', DateTime(2026, 1, 1)),
      _b('LATE', '2029-10-31', DateTime(2026, 1, 1)),
      _b('SOON-NEW', '2028-03-31', DateTime(2026, 6, 1)),
      _b('SOON-OLD', '2028-03-31', DateTime(2026, 2, 1)),
      _b('TODAY', '2026-12-22', DateTime(2026, 1, 1)),
      _b('EMPTY-SOONEST', '2027-01-31', DateTime(2026, 1, 1), stock: 0),
    ], today);
    expect(sorted.map((b) => b.batchNumber),
        ['TODAY', 'SOON-OLD', 'SOON-NEW', 'LATE', 'UNDATED', 'EMPTY-SOONEST', 'EXPIRED']);
  });

  test('upsert: same number ignoring case and spaces is one batch; only given details change', () async {
    final a = await BatchService.upsertByNumber(
        productId: 'p1', batchNumber: ' 66PPR26009 ', expiryDate: '2028-03-31', mrp: 300);
    expect(a.batchNumber, '66PPR26009');
    final b = await BatchService.upsertByNumber(
        productId: 'p1', batchNumber: '66ppr26009', purchaseCost: 167.42);
    expect(b.id, a.id);
    expect(b.expiryDate, '2028-03-31');
    expect(b.mrp, 300);
    expect(b.purchaseCost, 167.42);
    expect(await db.query('product_batches'), hasLength(1));
  });

  test('stock: add/take keeps products.stock = sum of batches, negative allowed', () async {
    final a = await BatchService.upsertByNumber(productId: 'p1', batchNumber: 'A');
    final b = await BatchService.upsertByNumber(productId: 'p1', batchNumber: 'B');
    await BatchService.addStock(a.id, 10);
    await expectInvariant();
    await BatchService.addStock(b.id, 5);
    expect(await productStock(), 15);
    await BatchService.addStock(a.id, -12);
    expect((await BatchService.getById(a.id))!.stock, -2);
    expect(await productStock(), 3);
    await expectInvariant();
  });

  test('delete: refused while stock is left; deleted batch revives on upsert or stock', () async {
    final a = await BatchService.upsertByNumber(productId: 'p1', batchNumber: 'A');
    await BatchService.addStock(a.id, 4);
    expect(await BatchService.deleteBatch(a.id), isFalse);
    await BatchService.addStock(a.id, -4);
    expect(await BatchService.deleteBatch(a.id), isTrue);
    expect(await BatchService.listForProduct('p1'), isEmpty);
    expect(await BatchService.listForProduct('p1', includeDeleted: true), hasLength(1));

    final revived = await BatchService.upsertByNumber(productId: 'p1', batchNumber: 'a');
    expect(revived.id, a.id);
    expect(revived.deletedAt, isNull);

    await BatchService.deleteBatch(a.id);
    await BatchService.addStock(a.id, 2); // e.g. void of an old sale
    expect((await BatchService.getById(a.id))!.deletedAt, isNull);
    expect(await productStock(), 2);
    await expectInvariant();
  });

  test('runs inside a caller transaction', () async {
    await db.transaction((txn) async {
      final a = await BatchService.upsertByNumber(
          productId: 'p1', batchNumber: 'T', ex: txn);
      await BatchService.addStock(a.id, 7, ex: txn);
    });
    expect(await productStock(), 7);
  });

  test('invoice line batch id survives save, load and edit', () async {
    final invoice = Invoice(
      id: 'i1',
      customer: Customer(
          id: 'c1', name: 'C1', email: '', phone: '', address: '', gstin: ''),
      items: [InvoiceItem(product: _product, quantity: 1, batchId: 'batch-1')],
      date: DateTime(2026, 12, 22),
      notes: '',
      type: 'Quotation',
    );
    await InvoiceService.insertInvoice(invoice);
    final saved = (await InvoiceService.getInvoiceById('i1'))!;
    expect(saved.items.single.batchId, 'batch-1');

    saved.items.single.batchId = 'batch-2';
    await InvoiceService.updateInvoice(saved);
    expect((await InvoiceService.getInvoiceById('i1'))!.items.single.batchId,
        'batch-2');
  });

  test('purchase line and ledger row keep batch fields', () {
    final item = PurchaseBillItem.fromMap(PurchaseBillItem(
      productName: 'PPR Vaccine',
      quantity: 500,
      costPerUnit: 194,
      batchId: 'b1',
      batchNumber: '66PPR26009',
      manufactureDate: '2026-04-30',
      expiryDate: '2028-03-31',
      mrp: 300,
      salePrice: 232.8,
    ).toMap());
    expect([item.batchId, item.batchNumber, item.manufactureDate, item.expiryDate],
        ['b1', '66PPR26009', '2026-04-30', '2028-03-31']);
    expect([item.mrp, item.salePrice], [300, 232.8]);

    final tx = StockTransaction.fromMap(StockTransaction(
      id: 't1', productId: 'p1', transactionType: 'purchase',
      quantityChange: 500, stockBefore: 0, stockAfter: 500,
      transactionDate: DateTime(2026, 12, 22), batchId: 'b1',
    ).toMap());
    expect(tx.batchId, 'b1');
  });
}
