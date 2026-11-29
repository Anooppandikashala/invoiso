// M4 invoice number uniqueness (v68): the number is allocated from the
// same transaction as the insert (the UI's pre-generated number is
// display-only), a unique index on (type, invoice_number) is the backstop,
// and custom invoice numbers are unique per type.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/models/customer.dart';
import 'package:invoiso/models/invoice.dart';
import 'package:invoiso/models/invoice_item.dart';
import 'package:invoiso/models/product.dart';

final _product = Product(
  id: 'p1',
  name: 'Widget',
  description: '',
  price: 100,
  stock: 100,
  hsncode: '',
  tax_rate: 0,
);

Customer _customer(String id) => Customer(
      id: id,
      name: 'Customer $id',
      email: '',
      phone: '',
      address: '',
      gstin: '',
    );

Invoice _invoice(String id,
        {String? number,
        String? customNumber,
        String type = 'Invoice',
        bool isDraft = false}) =>
    Invoice(
      id: id,
      invoiceNumber: number,
      customInvoiceNumber: customNumber,
      customer: _customer('c1'),
      items: [InvoiceItem(product: _product, quantity: 1)],
      date: DateTime(2026, 1, 1),
      type: type,
      isDraft: isDraft,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_invoice_num_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  var n = 0;
  setUp(() async {
    await DatabaseHelper().switchToFile('inv_num_${n++}.db');
    await ProductService.insertProduct(_product);
  });

  test('insert assigns the number from the transaction, not the UI preview',
      () async {
    final invoice = _invoice('i1', number: '00000099');
    await InvoiceService.insertInvoice(invoice);
    final saved = (await InvoiceService.getInvoiceById('i1'))!;
    expect(saved.invoiceNumber, '00000001');
    // The assigned number is written back onto the passed invoice, so the
    // caller does not need to re-read the row for it.
    expect(invoice.invoiceNumber, '00000001');
  });

  test('sequential inserts get distinct sequential numbers', () async {
    await InvoiceService.insertInvoice(_invoice('i1'));
    await InvoiceService.insertInvoice(_invoice('i2'));
    expect((await InvoiceService.getInvoiceById('i1'))!.invoiceNumber,
        '00000001');
    expect((await InvoiceService.getInvoiceById('i2'))!.invoiceNumber,
        '00000002');
  });

  test('concurrent inserts get distinct numbers', () async {
    await Future.wait([
      InvoiceService.insertInvoice(_invoice('i1')),
      InvoiceService.insertInvoice(_invoice('i2')),
    ]);
    final numbers = {
      (await InvoiceService.getInvoiceById('i1'))!.invoiceNumber,
      (await InvoiceService.getInvoiceById('i2'))!.invoiceNumber,
    };
    expect(numbers, {'00000001', '00000002'});
  });

  test('numbers are unique per type', () async {
    await InvoiceService.insertInvoice(_invoice('i1', type: 'Invoice'));
    await InvoiceService.insertInvoice(_invoice('r1', type: 'Receipt'));
    expect((await InvoiceService.getInvoiceById('i1'))!.invoiceNumber,
        '00000001');
    expect((await InvoiceService.getInvoiceById('r1'))!.invoiceNumber,
        '00000001');
  });

  test('duplicate custom number is rejected on insert', () async {
    await InvoiceService.insertInvoice(
        _invoice('i1', customNumber: 'CUST-1'));
    expect(
        () => InvoiceService.insertInvoice(
            _invoice('i2', customNumber: 'CUST-1')),
        throwsA(isA<StateError>().having(
            (e) => e.message, 'message', contains('custom invoice number'))));
    // Same custom number on another type is fine.
    await InvoiceService.insertInvoice(
        _invoice('r1', type: 'Receipt', customNumber: 'CUST-1'));
    // No custom number is fine.
    await InvoiceService.insertInvoice(_invoice('i3'));
  });

  test('duplicate custom number is rejected on update, own number is fine',
      () async {
    await InvoiceService.insertInvoice(
        _invoice('i1', customNumber: 'CUST-1'));
    await InvoiceService.insertInvoice(
        _invoice('i2', customNumber: 'CUST-2'));
    expect(
        () => InvoiceService.updateInvoice(
            _invoice('i2', customNumber: 'CUST-1')),
        throwsStateError);
    await InvoiceService.updateInvoice(_invoice('i2', customNumber: 'CUST-2'));
    expect(
        (await InvoiceService.getInvoiceById('i2'))!.customInvoiceNumber,
        'CUST-2');
  });

  test('finalizing a draft assigns a fresh number in the transaction',
      () async {
    await InvoiceService.insertInvoice(_invoice('d1', isDraft: true));
    // Drafts stay unnumbered until finalized.
    expect((await InvoiceService.getInvoiceById('d1'))!.invoiceNumber, isNull);
    expect((await InvoiceService.getInvoiceById('d1'))!.isDraft, isTrue);
    final finalized = _invoice('d1', isDraft: false);
    await InvoiceService.updateInvoice(finalized);
    final saved = (await InvoiceService.getInvoiceById('d1'))!;
    expect(saved.isDraft, isFalse);
    expect(saved.invoiceNumber, '00000001');
    expect(finalized.invoiceNumber, '00000001');
  });

  test('v64 -> v68 upgrade renumbers duplicates and adds the unique index',
      () async {
    final db = await openDatabase(inMemoryDatabasePath, version: 64);
    // The v68 block also ensures product_metadata.mrp and the batch schema (see L9 test).
    await db.execute(
        'CREATE TABLE product_metadata (product_id TEXT PRIMARY KEY, mrp REAL)');
    await db.execute('CREATE TABLE products (id TEXT PRIMARY KEY)');
    await db.execute('CREATE TABLE invoice_items (id TEXT PRIMARY KEY, invoice_id TEXT)');
    await db.execute('CREATE TABLE purchase_bill_items (id TEXT PRIMARY KEY)');
    await db.execute('CREATE TABLE stock_transactions (id TEXT PRIMARY KEY)');
    await db.execute(
        'CREATE TABLE invoices (id TEXT PRIMARY KEY, type TEXT, '
        'invoice_number TEXT, date TEXT, deleted_at TEXT, tax_rate REAL, '
        'tax_mode TEXT, additional_costs TEXT, invoice_discount_type TEXT, '
        'invoice_discount_value REAL)');
    Future<void> row(String id, String type, String? number, String date) =>
        db.insert('invoices',
            {'id': id, 'type': type, 'invoice_number': number, 'date': date});
    await row('a1', 'Invoice', '00000001', '2026-01-01');
    await row('a2', 'Invoice', '00000001', '2026-01-02');
    await row('a3', 'Invoice', '00000002', '2026-01-03');
    await row('a4', 'Receipt', '00000001', '2026-01-01');
    await row('a5', 'Invoice', null, '2026-01-04');
    await row('a6', 'Invoice', null, '2026-01-05');

    await DatabaseHelper().upgradeDbForTest(db, 64, 68);

    Future<String?> numberOf(String id) async =>
        (await db.query('invoices',
                columns: ['invoice_number'],
                where: 'id = ?',
                whereArgs: [id]))
            .first['invoice_number'] as String?;
    expect(await numberOf('a1'), '00000001');
    // Later duplicate renumbered to MAX+1 for its type (max was 00000002).
    expect(await numberOf('a2'), '00000003');
    expect(await numberOf('a3'), '00000002');
    expect(await numberOf('a4'), '00000001');
    expect(await numberOf('a5'), isNull);
    expect(await numberOf('a6'), isNull);

    final index = await db.rawQuery(
        "SELECT sql FROM sqlite_master WHERE type='index' AND name='idx_inv_type_num_unique'");
    expect(index, hasLength(1));
    expect(index.first['sql'] as String, contains('UNIQUE'));

    final log = await db.query('_migration_log',
        where: 'step = ?', whereArgs: ['renumber_duplicate_invoice_number']);
    expect(log, hasLength(1));
    expect(log.first['message'], contains('a2'));
    expect(log.first['message'], contains('00000001 -> 00000003'));
    final stepLog = await db.query('_migration_log',
        where: 'version = ? AND step = ?',
        whereArgs: [68, 'unique_invoice_number']);
    expect(stepLog.single['status'], 'success');

    // The index now refuses a duplicate, and still allows NULL numbers.
    expect(
        () => row('a7', 'Invoice', '00000001', '2026-01-06'),
        throwsA(isA<DatabaseException>().having((e) => e.toString(),
            'message', contains('UNIQUE constraint failed'))));
    await row('a8', 'Invoice', null, '2026-01-07');
    await db.close();
  });

  test('fresh create at v68 has the unique index', () async {
    final db = await openDatabase(
      inMemoryDatabasePath,
      version: DatabaseHelper().dbVersion,
      onCreate: (db, v) => DatabaseHelper().createDbForTest(db, v),
    );
    expect(DatabaseHelper().dbVersion, 68);
    final index = await db.rawQuery(
        "SELECT sql FROM sqlite_master WHERE type='index' AND name='idx_inv_type_num_unique'");
    expect(index, hasLength(1));
    expect(index.first['sql'] as String, contains('UNIQUE'));
    await db.close();
  });
}
