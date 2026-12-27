// Regression test for the full historical upgrade chain.
//
// v4 (commit 4fd7ee2, 2025-10-14) is the oldest schema any real installed
// user could still be on — every version before it (v1-v3) predates the
// `path_provider`-based db location and lacked company_info/settings
// tables entirely, so no live install could realistically be stuck there.
// v4's schema is reproduced here verbatim from git history (see
// `git show 4fd7ee2:lib/database/database_helper.dart`) since that code no
// longer exists in the current file.
//
// This exercises the real `_upgradeDB` chain (via the @visibleForTesting
// upgradeDbForTest hook) end to end: v4 -> current dbVersion, on a live
// in-memory sqflite_common_ffi connection — the same way sqflite's real
// onUpgrade callback operates on an already-open Database, just invoked
// directly instead of via a version-triggered reopen (in-memory DBs don't
// survive close/reopen, so that path doesn't apply here anyway). Catches: a
// migration step assuming a column/table that didn't exist yet in v4, a
// step ordering bug, or old data getting clobbered/lost during the chain.
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';

const _v4Schema = [
  '''
    CREATE TABLE customers (
      id TEXT PRIMARY KEY,
      name TEXT,
      email TEXT,
      phone TEXT,
      address TEXT,
      gstin TEXT
    )
  ''',
  '''
    CREATE TABLE products (
      id TEXT PRIMARY KEY,
      name TEXT,
      description TEXT,
      price REAL,
      stock INTEGER,
      hsncode TEXT,
      tax_rate INTEGER
    )
  ''',
  '''
    CREATE TABLE invoices (
      id TEXT PRIMARY KEY,
      customer_id TEXT,
      customer_name TEXT,
      customer_email TEXT,
      customer_phone TEXT,
      customer_address TEXT,
      customer_gstin TEXT,
      date TEXT,
      notes TEXT,
      tax_rate REAL,
      type TEXT
    )
  ''',
  '''
    CREATE TABLE invoice_items (
      invoice_id TEXT,
      product_id TEXT,
      product_name TEXT,
      product_description TEXT,
      product_price REAL,
      product_tax_rate INTEGER,
      product_hsn_code TEXT,
      quantity INTEGER,
      discount REAL,
      PRIMARY KEY (invoice_id, product_id),
      FOREIGN KEY (invoice_id) REFERENCES invoices(id)
    )
  ''',
  '''
    CREATE TABLE users (
      id TEXT PRIMARY KEY,
      username TEXT UNIQUE,
      password TEXT,
      user_type TEXT
    )
  ''',
  '''
    CREATE TABLE company_info (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      address TEXT,
      phone TEXT,
      email TEXT,
      website TEXT,
      gstin TEXT
    )
  ''',
  '''
    CREATE TABLE settings (
      key TEXT PRIMARY KEY,
      value TEXT
    )
  ''',
];

Future<Database> _openV4WithSampleData() async {
  final db = await openDatabase(
    inMemoryDatabasePath,
    version: 4,
    onCreate: (db, v) async {
      for (final stmt in _v4Schema) {
        await db.execute(stmt);
      }
    },
  );

  await db.insert('customers', {
    'id': 'c1',
    'name': 'Old Customer',
    'email': 'old@example.com',
    'phone': '9999999999',
    'address': 'Old Address',
    'gstin': '',
  });
  await db.insert('products', {
    'id': 'p1',
    'name': 'Old Product',
    'description': '',
    'price': 100.0,
    'stock': 5,
    'hsncode': '1234',
    'tax_rate': 18,
  });
  await db.insert('invoices', {
    'id': 'i1',
    'customer_id': 'c1',
    'customer_name': 'Old Customer',
    'customer_email': 'old@example.com',
    'customer_phone': '9999999999',
    'customer_address': 'Old Address',
    'customer_gstin': '',
    'date': '2025-10-14',
    'notes': 'Pre-migration invoice',
    'tax_rate': 18.0,
    'type': 'Invoice',
  });
  await db.insert('invoice_items', {
    'invoice_id': 'i1',
    'product_id': 'p1',
    'product_name': 'Old Product',
    'product_description': '',
    'product_price': 100.0,
    'product_tax_rate': 18,
    'product_hsn_code': '1234',
    'quantity': 2,
    'discount': 0.0,
  });
  await db.insert('users', {
    'id': 'user-001',
    'username': 'admin',
    'password': 'admin',
    'user_type': 'admin',
  });
  await db.insert('company_info', {
    'name': 'Your Company Name',
    'address': '123 Street \nCity, State 12345',
    'phone': '9876543210',
    'email': 'info@yourcompany.com',
    'website': 'www.yourcompany.com',
    'gstin': '',
  });

  return db;
}

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  test('upgrading from v4 to current preserves old data and adds new columns',
      () async {
    final db = await _openV4WithSampleData();
    final currentVersion = DatabaseHelper().dbVersion;

    await DatabaseHelper().upgradeDbForTest(db, 4, currentVersion);

    // Old data survived the full chain.
    final invoice =
        (await db.query('invoices', where: 'id = ?', whereArgs: ['i1']))
            .first;
    expect(invoice['notes'], 'Pre-migration invoice');
    expect(invoice['customer_name'], 'Old Customer');

    final item = (await db.query('invoice_items',
            where: 'invoice_id = ?', whereArgs: ['i1']))
        .first;
    expect(item['product_name'], 'Old Product');
    expect(item['quantity'], 2);

    // New columns exist with sane defaults, didn't crash the chain.
    expect(invoice['currency_code'], 'INR');
    expect(invoice['tax_mode'], 'global');
    expect(invoice['customer_business_name'], '');

    final user = (await db.query('users',
            where: 'username = ?', whereArgs: ['admin']))
        .first;
    expect(user['salt'], isNull); // no salt was ever set for this legacy row
    expect(user['password_changed'], 0); // forced reset for admin, per v8 step

    // v41 added the per-line description. Pre-v41 rows stay NULL, and nothing
    // falls back to product_description, so reprinting an old invoice renders
    // exactly what it rendered before.
    expect(item.containsKey('description'), isTrue);
    expect(item['description'], isNull);

    // v50 added quotation status + quote<->invoice links. Legacy rows stay
    // NULL (read as 'draft', no link).
    expect(invoice.containsKey('status'), isTrue);
    expect(invoice['status'], isNull);
    expect(invoice['converted_to_invoice_id'], isNull);
    expect(invoice['converted_from_invoice_id'], isNull);

    // v58 added in-app private notes.
    expect(invoice.containsKey('private_notes'), isTrue);
    expect(invoice['private_notes'], isNull);

    // v59 added invoice photo attachments.
    expect(await db.query('invoice_attachments'), isEmpty);

    // v60 added the per-invoice uploaded payment QR choice.
    expect(invoice.containsKey('payment_qr_id'), isTrue);
    expect(invoice['payment_qr_id'], isNull);

    // v53 added purchase bills / suppliers / stock tracking.
    for (final table in [
      'suppliers',
      'purchase_bills',
      'purchase_bill_items',
      'stock_transactions',
      'supplier_payments',
    ]) {
      expect(await db.query(table), isEmpty);
    }
    final product = (await db.query('products')).first;
    expect(product.containsKey('last_purchase_date'), isTrue);
    expect(product['last_purchase_date'], isNull);
    final billItemCols =
        await db.rawQuery('PRAGMA table_info(purchase_bill_items)');
    expect(billItemCols.map((c) => c['name']), contains('cost_includes_tax'));
    final billCols = await db.rawQuery('PRAGMA table_info(purchase_bills)');
    expect(billCols.map((c) => c['name']), contains('is_draft'));

    // v55: existing customers/invoices default to "same as billing" with no
    // shipping, personal or custom field data, so they print as before.
    final customer =
        (await db.query('customers', where: 'id = ?', whereArgs: ['c1']))
            .first;
    expect(customer['shipping_same_as_billing'], 1);
    expect(customer['shipping_address'], '');
    expect(customer['dob'], '');
    expect(customer['age'], isNull);
    expect(customer['gender'], '');
    expect(customer['custom_fields'], isNull);
    expect(invoice['customer_shipping_same_as_billing'], 1);
    expect(invoice['customer_shipping_address'], '');
    expect(invoice['customer_age'], isNull);
    expect(invoice['customer_custom_fields'], isNull);

    final companyInfo = (await db.query('company_info')).first;
    expect(companyInfo['country'], 'India');
    expect(companyInfo['pan_number'], '');
    expect(companyInfo['fssai_code'], '');

    // v56 — return management. New invoice columns are NULL on legacy rows,
    // invoice_items.restocked defaults to 1, and the two new tables exist.
    expect(invoice.containsKey('original_invoice_id'), isTrue);
    expect(invoice['original_invoice_id'], isNull);
    expect(invoice['credit_settlement'], isNull);
    expect(item['restocked'], 1);
    expect(await db.query('customer_credits'), isEmpty);
    expect(await db.query('refunds'), isEmpty);
    final cnPrefix = (await db.query('settings',
            where: 'key = ?', whereArgs: ['credit_note_prefix']))
        .first;
    expect(cnPrefix['value'], 'CN-');
    // v49: exchange ledger table and per-product low-stock limit (NULL =
    // default, so old products keep the old threshold of 10).
    final ledgerCols = (await db.rawQuery('PRAGMA table_info(cash_ledger)'))
        .map((r) => r['name'])
        .toSet();
    expect(ledgerCols, containsAll(['entry_type', 'cash_delta', 'upi_delta']));
    expect(product.containsKey('low_stock_limit'), isTrue);
    expect(product['low_stock_limit'], isNull);

    await db.close();
  });

  test('v52: created_by usernames become user ids; edit log table added',
      () async {
    final db = await openDatabase(inMemoryDatabasePath);
    await db.execute(
        'CREATE TABLE users (id TEXT PRIMARY KEY, username TEXT UNIQUE)');
    // cash_ledger as it was at v51.
    await db.execute('''
      CREATE TABLE cash_ledger (
        id TEXT PRIMARY KEY, entry_type TEXT NOT NULL,
        cash_delta REAL NOT NULL DEFAULT 0, upi_delta REAL NOT NULL DEFAULT 0,
        date_time TEXT NOT NULL, created_by TEXT)''');
    // v52 also re-adds invoice_items.discount_is_percent.
    await db.execute('CREATE TABLE invoice_items (id TEXT PRIMARY KEY)');
    // Later blocks (v53 purchase bills, v54) also run and alter products.
    await db.execute('CREATE TABLE products (id TEXT PRIMARY KEY)');
    // v63 adds mrp to product_metadata.
    await db.execute('CREATE TABLE product_metadata (product_id TEXT PRIMARY KEY)');
    // v55 adds customer columns to customers + invoices.
    await db.execute('CREATE TABLE customers (id TEXT PRIMARY KEY)');
    // v67 calculates totals and adds a type + date index.
    await db.execute('CREATE TABLE invoices (id TEXT PRIMARY KEY, type TEXT, '
        'date TEXT, deleted_at TEXT, tax_rate REAL, tax_mode TEXT, '
        'additional_costs TEXT, invoice_discount_type TEXT, invoice_discount_value REAL)');
    // v56 seeds the credit/debit note prefixes.
    await db.execute(
        'CREATE TABLE settings (key TEXT PRIMARY KEY, value TEXT)');
    await db.insert('users', {'id': 'user-001', 'username': 'admin'});
    await db.insert('users', {'id': '[#a1b2c]', 'username': 'staff'});
    for (final (id, by) in [('1', 'staff'), ('2', 'admin'), ('3', 'gone'), ('4', null)]) {
      await db.insert('cash_ledger', {
        'id': id,
        'entry_type': 'expense',
        'date_time': '2026-09-25T10:00:00.000',
        'created_by': by,
      });
    }

    await DatabaseHelper().upgradeDbForTest(db, 51, 52);

    final rows = await db.query('cash_ledger', orderBy: 'id');
    expect(rows.map((r) => r['created_by']),
        ['[#a1b2c]', 'user-001', 'gone', null]);
    expect(rows.first.containsKey('created_at'), isTrue);
    expect(await db.query('cash_ledger_history'), isEmpty);
    await db.close();
  });

  // The purchase-bills branch used v41/v42 for its own steps before main was
  // merged in, so a dev DB from that build sits at v42 without main's
  // invoice_items.description. The v53 block must re-add it.
  test('DB at old branch v42 without description column gets it back',
      () async {
    final db = await _openV4WithSampleData();
    final helper = DatabaseHelper();
    await helper.upgradeDbForTest(db, 4, helper.dbVersion);
    await db.execute('ALTER TABLE invoice_items DROP COLUMN description');

    await helper.upgradeDbForTest(db, 42, helper.dbVersion);

    final cols = await db.rawQuery('PRAGMA table_info(invoice_items)');
    expect(cols.map((c) => c['name']), contains('description'));

    await db.close();
  });
  // purchase_bills.is_draft was first added inside the v52 block, after dev
  // DBs (and backups taken from them) had already reached v52 — a v52 DB
  // without the column must still get it.
  test('DB at v52 without purchase_bills.is_draft gets it', () async {
    final db = await _openV4WithSampleData();
    final helper = DatabaseHelper();
    await helper.upgradeDbForTest(db, 4, helper.dbVersion);
    await db.execute('ALTER TABLE purchase_bills DROP COLUMN is_draft');

    await helper.upgradeDbForTest(db, 52, helper.dbVersion);

    final cols = await db.rawQuery('PRAGMA table_info(purchase_bills)');
    expect(cols.map((c) => c['name']), contains('is_draft'));

    await db.close();
  });

  // Dev DBs / backups of the purchase-bills branch reached v53 (its old
  // numbering) without main's cash ledger (v51/v52). The v54 block re-runs it.
  test('DB at branch v53 without cash ledger gets it', () async {
    final db = await _openV4WithSampleData();
    final helper = DatabaseHelper();
    await helper.upgradeDbForTest(db, 4, helper.dbVersion);
    await db.execute('DROP TABLE cash_ledger');
    await db.execute('DROP TABLE cash_ledger_history');
    await db.execute('ALTER TABLE products DROP COLUMN low_stock_limit');

    await helper.upgradeDbForTest(db, 53, helper.dbVersion);

    final ledgerCols = await db.rawQuery('PRAGMA table_info(cash_ledger)');
    expect(ledgerCols.map((c) => c['name']), contains('created_at'));
    expect(await db.query('cash_ledger_history'), isEmpty);
    final productCols = await db.rawQuery('PRAGMA table_info(products)');
    expect(productCols.map((c) => c['name']), contains('low_stock_limit'));

    await db.close();
  });

  // Save Draft (v57): existing invoices stay final.
  test('v57 adds invoices.is_draft; existing invoices stay final', () async {
    final db = await _openV4WithSampleData();
    final helper = DatabaseHelper();
    await helper.upgradeDbForTest(db, 4, helper.dbVersion);

    final cols = await db.rawQuery('PRAGMA table_info(invoices)');
    expect(cols.map((c) => c['name']), contains('is_draft'));
    final row = (await db.query('invoices', where: "id = 'i1'")).single;
    expect(row['is_draft'], 0);

    await db.close();
  });

  // Dev DBs of invoice-save-draft-option reached its v48 (is_draft) and so
  // skipped main's v48 performance indexes — v57 adds them back.
  test('DB from the draft branch (is_draft, no v48 indexes) gets the indexes',
      () async {
    final db = await _openV4WithSampleData();
    final helper = DatabaseHelper();
    await helper.upgradeDbForTest(db, 4, helper.dbVersion);
    await db.execute('DROP INDEX idx_inv_type_del_id');
    await db.execute('DROP INDEX idx_customers_phone');

    await helper.upgradeDbForTest(db, 56, helper.dbVersion);

    final indexes = (await db.rawQuery(
            "SELECT name FROM sqlite_master WHERE type = 'index'"))
        .map((r) => r['name']);
    expect(indexes, containsAll(['idx_inv_type_del_id', 'idx_customers_phone']));

    await db.close();
  });

  test('v63 adds product_metadata.mrp; existing metadata rows keep values',
      () async {
    final db = await _openV4WithSampleData();
    final helper = DatabaseHelper();
    await helper.upgradeDbForTest(db, 4, 62);
    await db.insert('product_metadata',
        {'product_id': 'p1', 'batch_number': 'B-1'});

    await helper.upgradeDbForTest(db, 62, helper.dbVersion);

    final row = (await db.query('product_metadata')).single;
    expect(row['batch_number'], 'B-1');
    expect(row.containsKey('mrp'), isTrue);
    expect(row['mrp'], isNull);

    await db.close();
  });

  test('v63 resets PDF landscape unless the template is Grid Classic', () async {
    Future<String?> landscapeAfter(String? template) async {
      final db = await _openV4WithSampleData();
      final helper = DatabaseHelper();
      await helper.upgradeDbForTest(db, 4, 62);
      await db.insert('settings', {'key': 'pdf_landscape', 'value': 'true'},
          conflictAlgorithm: ConflictAlgorithm.replace);
      await db.delete('settings', where: "key = 'invoice_template'");
      if (template != null) {
        await db.insert('settings', {'key': 'invoice_template', 'value': template});
      }
      await helper.upgradeDbForTest(db, 62, helper.dbVersion);
      final value = (await db.query('settings',
              where: "key = 'pdf_landscape'"))
          .single['value'] as String?;
      await db.close();
      return value;
    }

    expect(await landscapeAfter('gridClassic'), 'true');
    expect(await landscapeAfter('classic'), 'false');
    expect(await landscapeAfter(null), 'false');
  });

  test('v64 adds batch tables/columns; existing data kept, no batches made',
      () async {
    final db = await _openV4WithSampleData();
    final helper = DatabaseHelper();
    await helper.upgradeDbForTest(db, 4, 63);
    final before = (await db.query('products')).length;

    await helper.upgradeDbForTest(db, 63, helper.dbVersion);

    expect(await db.query('product_batches'), isEmpty);
    final products = await db.query('products');
    expect(products, hasLength(before));
    for (final p in products) {
      expect(p['batch_tracking'], 1);
    }
    Future<Set<String>> cols(String t) async =>
        (await db.rawQuery('PRAGMA table_info($t)')).map((r) => r['name'] as String).toSet();
    expect(await cols('invoice_items'), contains('batch_id'));
    expect(await cols('stock_transactions'), contains('batch_id'));
    expect(await cols('purchase_bill_items'), containsAll(['batch_id', 'batch_number',
        'manufacture_date', 'expiry_date', 'mrp', 'sale_price', 'discount_percent']));
    await db.close();
  });

  test('v64: upgraded and fresh schemas have the same columns on batch tables',
      () async {
    final upgraded = await _openV4WithSampleData();
    final helper = DatabaseHelper();
    await helper.upgradeDbForTest(upgraded, 4, helper.dbVersion);
    final fresh = await openDatabase(inMemoryDatabasePath,
        version: helper.dbVersion,
        onCreate: (d, v) => helper.createDbForTest(d, v),
        singleInstance: false);

    Future<Set<String>> cols(Database db, String t) async =>
        (await db.rawQuery('PRAGMA table_info($t)')).map((r) => r['name'] as String).toSet();
    for (final t in ['product_batches', 'products', 'invoice_items',
        'purchase_bill_items', 'stock_transactions']) {
      expect(await cols(upgraded, t), await cols(fresh, t), reason: t);
    }
    await upgraded.close();
    await fresh.close();
  });

  test('v67 stores every invoice total, trashed ones too, and repairs stale ones',
      () async {
    final db = await _openV4WithSampleData();
    final helper = DatabaseHelper();
    // 66: the bookshop-client branch, with its own columns.
    await helper.upgradeDbForTest(db, 4, 64);
    await db.execute('ALTER TABLE product_metadata ADD COLUMN isbn TEXT');
    final id = (await db.query('invoices')).first['id'] as String;
    await db.delete('invoice_items');
    await db.insert('invoice_items', {'id': 'x', 'invoice_id': id, 'product_id': 'p1',
        'product_name': 'P', 'product_price': 100.0, 'quantity': 3.0, 'discount': 0.0});
    await db.update('invoices', {'tax_mode': 'global', 'tax_rate': 0.18,
        'deleted_at': '2026-01-01', 'additional_costs': '[{"label":"Freight","amount":10}]'});
    Future<Object?> total() async => (await db.query('invoices')).first['total_amount'];

    await helper.upgradeDbForTest(db, 66, helper.dbVersion);
    expect(await total(), closeTo(364, 1e-9));

    // An older app version edits the invoice (and stamps the file down).
    await db.update('invoice_items', {'quantity': 1.0});
    await helper.upgradeDbForTest(db, 64, helper.dbVersion);
    expect(await total(), closeTo(128, 1e-9));

    final fresh = await openDatabase(inMemoryDatabasePath,
        version: helper.dbVersion,
        onCreate: (d, v) => helper.createDbForTest(d, v),
        singleInstance: false);
    Future<Set<Object?>> names(Database d) async => {
          for (final r in await d.rawQuery('PRAGMA table_info(invoices)')) r['name'],
          for (final r in await d.rawQuery("SELECT name FROM sqlite_master "
              "WHERE type = 'index' AND name = 'idx_inv_type_del_date'")) r['name'],
        };
    expect(await names(db), await names(fresh));
    await fresh.close();
    await db.close();
  });
}
