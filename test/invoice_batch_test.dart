// Batch-wise stock (BatchStockPlan.md) P4: invoice lines take stock from
// their batch (picked, else earliest expiry with stock); edit and void give
// it back to the same batch; quotations / drafts move nothing.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/services/pdf/pdf_widgets.dart';

final _product = Product(
    id: 'vac', name: 'PPR Vaccine', description: '', price: 230, stock: 0,
    hsncode: '3002', tax_rate: 5);

Invoice _doc(String id, List<InvoiceItem> items,
        {String type = 'Invoice', bool isDraft = false}) =>
    Invoice(
      id: id,
      customer: Customer(
          id: 'c1', name: 'C1', email: '', phone: '', address: '', gstin: ''),
      items: items,
      date: DateTime(2026, 12, 22),
      type: type,
      taxMode: TaxMode.perItem,
      isDraft: isDraft,
    );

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
        productId: 'vac', batchNumber: 'SOON', expiryDate: '2027-06-30', mrp: 280);
    final b = await BatchService.upsertByNumber(
        productId: 'vac', batchNumber: 'LATER', expiryDate: '2028-03-31', mrp: 300);
    await BatchService.addStock(a.id, 10);
    await BatchService.addStock(b.id, 10);
    soon = a.id;
    later = b.id;
  });
  tearDown(() async {
    DatabaseHelper.setTestDatabase(null);
    await db.close();
  });

  Future<int> batchStock(String id) async => (await BatchService.getById(id))!.stock;
  Future<int> total() async => (await ProductService.getProductById('vac'))!.stock;

  test('no batch picked: earliest expiry; batch and its details saved on the line', () async {
    await InvoiceService.insertInvoice(_doc('i1', [InvoiceItem(product: _product, quantity: 4)]));
    expect(await batchStock(soon), 6);
    expect(await total(), 16);
    final line = (await InvoiceService.getInvoiceById('i1'))!.items.single;
    expect(line.batchId, soon);
    expect([line.metadata!.batchNumber, line.metadata!.expiryDate], ['SOON', '2027-06-30']);
    expect(line.metadata!.mrp, 280);
  });

  test('picked batch is used; more than it holds goes negative', () async {
    await InvoiceService.insertInvoice(_doc('i1', [
      InvoiceItem(product: _product, quantity: 3, batchId: later),
      InvoiceItem(product: _product, quantity: 12, batchId: soon),
    ]));
    expect(await batchStock(later), 7);
    expect(await batchStock(soon), -2);
    expect(await total(), 5);
  });

  test('edit: old qty back to its batch, new qty out of the new batch', () async {
    await InvoiceService.insertInvoice(_doc('i1', [InvoiceItem(product: _product, quantity: 4)]));
    final inv = (await InvoiceService.getInvoiceById('i1'))!;
    inv.items.single.quantity = 2;
    await InvoiceService.updateInvoice(inv);
    expect(await batchStock(soon), 8);

    final again = (await InvoiceService.getInvoiceById('i1'))!;
    again.items.single.batchId = later;
    await InvoiceService.updateInvoice(again);
    expect(await batchStock(soon), 10);
    expect(await batchStock(later), 8);
    expect(await total(), 18);
    final m = (await InvoiceService.getInvoiceById('i1'))!.items.single.metadata!;
    expect([m.batchNumber, m.expiryDate, m.mrp], ['LATER', '2028-03-31', 300]);
  });

  test('ledger: sale, edit reversal + re-sale, void — each a sale row with its batch', () async {
    await InvoiceService.insertInvoice(_doc('i1', [InvoiceItem(product: _product, quantity: 4)]));
    final inv = (await InvoiceService.getInvoiceById('i1'))!;
    inv.items.single.quantity = 3;
    await InvoiceService.updateInvoice(inv);
    await InvoiceService.declineInvoice('i1');
    final rows = await db.query('stock_transactions', orderBy: 'rowid');
    expect(rows.map((r) => [r['transaction_type'], r['quantity_change'], r['batch_id'], r['reference_id']]),
        [
          ['sale', -4.0, soon, 'i1'],
          ['sale', 4.0, soon, 'i1'],
          ['sale', -3.0, soon, 'i1'],
          ['sale', 3.0, soon, 'i1'],
        ]);
    expect(rows.first['stock_before'], 20.0);
    expect(rows.first['stock_after'], 16.0);
    expect(rows.last['notes'], 'invoice void');
  });

  test('undated OPENING sale does not print the product\'s newer expiry / MRP', () async {
    await db.update('product_batches', {'stock': 0}, where: 'product_id = ?', whereArgs: ['vac']);
    final opening = await BatchService.upsertByNumber(productId: 'vac', batchNumber: 'OPENING');
    await BatchService.addStock(opening.id, 5);
    final withMeta = InvoiceItem(product: _product, quantity: 1, batchId: opening.id,
        metadata: ProductMetadata(productId: 'vac', batchNumber: 'LATER', expiryDate: '2028-03-31', mrp: 300));
    await InvoiceService.insertInvoice(_doc('i1', [withMeta]));
    final m = (await InvoiceService.getInvoiceById('i1'))!.items.single.metadata!;
    expect([m.batchNumber, m.expiryDate, m.mrp], [null, null, null]);
  });

  test('void gives the stock back to the batch it left', () async {
    await InvoiceService.insertInvoice(
        _doc('i1', [InvoiceItem(product: _product, quantity: 5, batchId: later)]));
    await InvoiceService.declineInvoice('i1');
    expect(await batchStock(later), 10);
    expect(await total(), 20);
  });

  test('quotation and draft move nothing; converting / finalising does', () async {
    await InvoiceService.insertInvoice(_doc('q1',
        [InvoiceItem(product: _product, quantity: 2, batchId: later)], type: 'Quotation'));
    await InvoiceService.insertInvoice(
        _doc('d1', [InvoiceItem(product: _product, quantity: 1)], isDraft: true));
    expect(await total(), 20);

    await InvoiceService.insertInvoice(
        _doc('i1', [InvoiceItem(product: _product, quantity: 2, batchId: later)]));
    expect(await batchStock(later), 8);

    final draft = (await InvoiceService.getInvoiceById('d1'))!;
    await InvoiceService.updateInvoice(_doc('d1', draft.items));
    expect(await batchStock(soon), 9);
  });

  test('sale from before batch mode: void returns it to the seeded batch', () async {
    await BatchService.disableMode();
    await ProductService.insertProduct(Product(
        id: 'old', name: 'Old', description: '', price: 10, stock: 10,
        hsncode: '', tax_rate: 0));
    final oldProduct = (await ProductService.getProductById('old'))!;
    await InvoiceService.insertInvoice(
        _doc('i1', [InvoiceItem(product: oldProduct, quantity: 4)])); // 10 → 6
    await BatchService.enableMode(); // 6 → OPENING
    final dated = await BatchService.upsertByNumber(
        productId: 'old', batchNumber: 'NEW', expiryDate: '2027-01-31');
    await BatchService.addStock(dated.id, 5);

    // No-change re-save: nothing moves between batches, line stays unstamped.
    final inv = (await InvoiceService.getInvoiceById('i1'))!;
    await InvoiceService.updateInvoice(inv);
    expect((await BatchService.findByNumber('old', 'OPENING'))!.stock, 6);
    expect((await BatchService.getById(dated.id))!.stock, 5);
    expect((await InvoiceService.getInvoiceById('i1'))!.items.single.batchId, isNull);

    await InvoiceService.declineInvoice('i1');
    expect((await BatchService.findByNumber('old', 'OPENING'))!.stock, 10);
    expect((await ProductService.getProductById('old'))!.stock, 15);
  });

  test('batch mode off: sales move products.stock only', () async {
    await BatchService.disableMode();
    await InvoiceService.insertInvoice(_doc('i1', [InvoiceItem(product: _product, quantity: 4)]));
    expect(await total(), 16);
    expect(await batchStock(soon), 10);
    expect((await InvoiceService.getInvoiceById('i1'))!.items.single.batchId, isNull);
  });

  test('PDF: batch line month-end dates print MMM/YYYY; other dates in full', () {
    final m = ProductMetadata(productId: 'vac', expiryDate: '2028-03-31', manufactureDate: '2026-11-15');
    final batchLine = InvoiceItem(product: _product, quantity: 1, batchId: 'b', metadata: m);
    final plainLine = InvoiceItem(product: _product, quantity: 1, metadata: m);
    expect(pdfMetaCellValue(batchLine, 'expiryDate', 'dd/MM/yyyy'), 'MAR/2028');
    expect(pdfMetaCellValue(batchLine, 'manufactureDate', 'dd/MM/yyyy'), '15/11/2026');
    expect(pdfMetaCellValue(plainLine, 'expiryDate', 'dd/MM/yyyy'), '31/03/2028');
  });
}
