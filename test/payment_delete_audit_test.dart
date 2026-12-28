// L9 payment delete audit trail (v68): deleting a payment writes an audit
// row (who/when/amount/receipt) in the same transaction as the delete, and
// the paid/outstanding aggregations keep reading invoice_payments only.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/payment_service.dart';
import 'package:invoiso/models/user.dart';

final _admin = User(
    id: 'admin-1', username: 'admin', password: '', userType: 'admin');
final _regular = User(
    id: 'user-1', username: 'regular', password: '', userType: 'user');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_payment_audit_test');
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
  setUp(() async => DatabaseHelper().switchToFile('pay_audit_${n++}.db'));

  Future<void> seedPayment(String id, double amount, String receipt) async {
    final db = await DatabaseHelper().database;
    await db.insert('invoice_payments', {
      'id': id,
      'invoice_id': 'inv-1',
      'invoice_number': '00000001',
      'receipt_number': receipt,
      'amount_paid': amount,
      'tax_amount_paid': 0.0,
      'previously_paid': 0.0,
      'balance_after': 0.0,
      'date_paid': '2026-11-29',
    });
  }

  Future<List<Map<String, Object?>>> auditRows() async {
    final db = await DatabaseHelper().database;
    return db.query('payment_deletes');
  }

  test('delete writes the audit row and totals drop by exactly the amount',
      () async {
    await seedPayment('pay-1', 250.0, 'R1');
    await seedPayment('pay-2', 100.0, 'R2');
    expect(await PaymentService.getTotalPaidForInvoice('inv-1'), 350.0);

    await PaymentService.deletePayment('pay-1', actingUser: _admin);

    final db = await DatabaseHelper().database;
    expect(
        await db.query('invoice_payments',
            where: 'id = ?', whereArgs: ['pay-1']),
        isEmpty);
    expect(await PaymentService.getTotalPaidForInvoice('inv-1'), 100.0);

    final rows = await auditRows();
    expect(rows, hasLength(1));
    final row = rows.first;
    expect(row['payment_id'], 'pay-1');
    expect(row['invoice_id'], 'inv-1');
    expect(row['amount_paid'], 250.0);
    expect(row['receipt_number'], 'R1');
    expect(row['deleted_by_user_id'], 'admin-1');
    final deletedAt = DateTime.tryParse(row['deleted_at'] as String);
    expect(deletedAt, isNotNull);
    expect(
        DateTime.now().difference(deletedAt!).inMinutes.abs(), lessThan(5));
  });

  test('non-admin delete is refused (M2) with no audit row written',
      () async {
    await seedPayment('pay-3', 50.0, 'R3');
    expect(() => PaymentService.deletePayment('pay-3', actingUser: _regular),
        throwsStateError);
    final db = await DatabaseHelper().database;
    expect(
        await db.query('invoice_payments',
            where: 'id = ?', whereArgs: ['pay-3']),
        hasLength(1));
    expect(await auditRows(), isEmpty);
  });

  test('deleting a payment that does not exist writes no audit row',
      () async {
    await PaymentService.deletePayment('no-such-payment',
        actingUser: _admin);
    expect(await auditRows(), isEmpty);
  });

  test('v64 -> v68 upgrade creates payment_deletes and logs the step',
      () async {
    final db = await openDatabase(inMemoryDatabasePath, version: 64, singleInstance: false);
    // A v64 database from the earlier audit build: product_metadata has
    // no mrp column and there are no batch tables yet, so the v68 block
    // must add both.
    await db.execute(
        'CREATE TABLE product_metadata (product_id TEXT PRIMARY KEY)');
    await db.execute('CREATE TABLE products (id TEXT PRIMARY KEY)');
    await db.execute('CREATE TABLE invoice_items (id TEXT PRIMARY KEY, '
        'invoice_id TEXT, quantity REAL, product_price REAL, '
        'product_tax_rate REAL, product_price_includes_tax INTEGER, '
        'discount REAL, discount_per_unit INTEGER, '
        'discount_is_percent INTEGER, unit_price REAL, extra_cost REAL)');
    await db.execute(
        'CREATE TABLE purchase_bill_items (id TEXT PRIMARY KEY)');
    await db.execute('CREATE TABLE stock_transactions (id TEXT PRIMARY KEY)');
    await db.execute('CREATE TABLE invoices (id TEXT PRIMARY KEY, '
        'invoice_number TEXT, type TEXT, is_draft INTEGER DEFAULT 0, '
        'tax_rate REAL DEFAULT 0, tax_mode TEXT, deleted_at TEXT, date TEXT, invoice_discount_type TEXT, '
        'invoice_discount_value REAL DEFAULT 0, additional_costs TEXT)');
    await db.execute(
        'CREATE TABLE settings (key TEXT PRIMARY KEY, value TEXT)');
    await DatabaseHelper().upgradeDbForTest(db, 64, 68);
    final cols = await db.rawQuery('PRAGMA table_info(product_metadata)');
    expect(cols.map((c) => c['name']), contains('mrp'));
    final tables = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='payment_deletes'");
    expect(tables, hasLength(1));
    final batches = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='product_batches'");
    expect(batches, hasLength(1));
    final log = await db.query('_migration_log',
        where: 'version = ? AND step = ?', whereArgs: [68, 'payment_deletes_table']);
    expect(log, hasLength(1));
    expect(log.first['status'], 'success');
    await db.close();
  });

  test('fresh create at v68 has payment_deletes', () async {
    final db = await openDatabase(
      inMemoryDatabasePath,
      version: DatabaseHelper().dbVersion,
      singleInstance: false,
      onCreate: (db, v) => DatabaseHelper().createDbForTest(db, v),
    );
    expect(DatabaseHelper().dbVersion, 68);
    final tables = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='payment_deletes'");
    expect(tables, hasLength(1));
    await db.close();
  });
}
