// Batch-wise stock (BatchStockPlan.md) P5: a credit note returns stock to
// the batch the line was sold from (else the default batch), void takes it
// out again; not-restocked lines move nothing; returned qty per batch.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/database/return_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/refund.dart';

final _product = Product(
    id: 'vac', name: 'PPR Vaccine', description: '', price: 230, stock: 0,
    hsncode: '', tax_rate: 0);
final _customer =
    Customer(id: 'c1', name: 'C1', email: '', phone: '', address: '', gstin: '');

Invoice _sale(String id, List<InvoiceItem> items) => Invoice(
    id: id, customer: _customer, items: items, date: DateTime(2026, 12, 22),
    type: 'Invoice');

Invoice _cn(String id, List<InvoiceItem> items, {String? against}) => Invoice(
    id: id, customer: _customer, items: items, date: DateTime(2026, 12, 23),
    type: 'Credit Note', originalInvoiceId: against,
    creditSettlement: CreditSettlement.customerCredit);

void main() {
  late Database db;
  late String soon, later;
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
    await BatchService.enableMode();
    final a = await BatchService.upsertByNumber(
        productId: 'vac', batchNumber: 'SOON', expiryDate: '2027-06-30');
    final b = await BatchService.upsertByNumber(
        productId: 'vac', batchNumber: 'LATER', expiryDate: '2028-03-31');
    await BatchService.addStock(a.id, 10);
    await BatchService.addStock(b.id, 10);
    soon = a.id;
    later = b.id;
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  Future<num> batchStock(String id) async => (await BatchService.getById(id))!.stock;
  Future<num> total() async => (await ProductService.getProductById('vac'))!.stock;

  test('return goes to the batch it was sold from; void takes it out again', () async {
    await InvoiceService.insertInvoice(
        _sale('i1', [InvoiceItem(product: _product, quantity: 4, batchId: later)]));
    await ReturnService.createCreditNote(creditNote: _cn('cn1',
        [InvoiceItem(product: _product, quantity: 3, batchId: later)], against: 'i1'));
    expect(await batchStock(later), 9);
    expect(await batchStock(soon), 10);
    expect(await total(), 19);
    final row = (await db.query('stock_transactions',
            where: "reference_id = 'cn1'"))
        .single;
    expect([row['quantity_change'], row['batch_id'], row['notes']], [3.0, later, 'credit note']);

    await ReturnService.voidCreditNote('cn1');
    expect(await batchStock(later), 6);
    expect(await total(), 16);
  });

  test('returns are capped per batch, not only per product', () async {
    await InvoiceService.insertInvoice(_sale('i1', [
      InvoiceItem(product: _product, quantity: 2, batchId: soon),
      InvoiceItem(product: _product, quantity: 3, batchId: later),
    ]));
    await expectLater(
        ReturnService.createCreditNote(creditNote: _cn('cn1',
            [InvoiceItem(product: _product, quantity: 3, batchId: soon)], against: 'i1')),
        throwsA(isA<ReturnExceedsLeftException>().having((e) => e.left, 'left', 2)));
    expect(await total(), 15);
  });

  test('not restocked: no batch moves', () async {
    await InvoiceService.insertInvoice(
        _sale('i1', [InvoiceItem(product: _product, quantity: 4, batchId: soon)]));
    await ReturnService.createCreditNote(creditNote: _cn('cn1', [
      InvoiceItem(product: _product, quantity: 2, batchId: soon, restocked: false)
    ], against: 'i1'));
    expect(await batchStock(soon), 6);
  });

  test('line with no batch (sold before batch mode) → default batch', () async {
    await BatchService.disableMode();
    await ProductService.insertProduct(Product(
        id: 'old', name: 'Old', description: '', price: 10, stock: 10,
        hsncode: '', tax_rate: 0));
    final old = (await ProductService.getProductById('old'))!;
    await InvoiceService.insertInvoice(_sale('i1', [InvoiceItem(product: old, quantity: 4)]));
    await BatchService.enableMode(); // 6 → OPENING
    await ReturnService.createCreditNote(
        creditNote: _cn('cn1', [InvoiceItem(product: old, quantity: 4)], against: 'i1'));
    expect((await BatchService.findByNumber('old', 'OPENING'))!.stock, 10);
    expect((await ProductService.getProductById('old'))!.stock, 10);
  });

  test('returned qty keyed by product + batch', () async {
    await InvoiceService.insertInvoice(_sale('i1', [
      InvoiceItem(product: _product, quantity: 3, batchId: soon),
      InvoiceItem(product: _product, quantity: 2, batchId: later),
    ]));
    await ReturnService.createCreditNote(creditNote: _cn('cn1',
        [InvoiceItem(product: _product, quantity: 2, batchId: soon)], against: 'i1'));
    expect(await ReturnService.getReturnedQtyByBatch('i1'), {'vac|$soon': 2.0});
    expect(await ReturnService.getReturnedQtyByLine('i1'), {'vac': 2.0});
  });

  test('batch mode off: credit note moves products.stock only', () async {
    await BatchService.disableMode();
    await ReturnService.createCreditNote(
        creditNote: _cn('cn1', [InvoiceItem(product: _product, quantity: 2)]));
    expect(await total(), 22);
    expect(await batchStock(soon), 10);
  });
}
