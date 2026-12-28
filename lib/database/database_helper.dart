import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import 'package:invoiso/database/invoice_total_service.dart';
import 'package:invoiso/common/gst_utils.dart';
import 'package:invoiso/utils/app_logger.dart';
import 'package:invoiso/utils/password_utils.dart';

const _tag = 'DatabaseHelper';

/// Placeholder `company_info.name` seeded by `_createDB`.
const seedCompanyName = 'Your Company Name';
// Seed Company Info placeholders — Forgot username never accepts them as proof.
const seedCompanyEmail = 'info@yourcompany.com';
const seedCompanyPhone = '9876543210';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();
  static String? _path;
  static String? get path => _path;
  static Database? _database;
  static String _dbFileName = 'invoice_manager.db';
  final dbVersion = 68;

  /// Startup only, before anything has opened a connection yet — just points
  /// at the right file for the first `_initDB()` call. No close/reopen, so
  /// it's safe to call unconditionally even when the default filename is
  /// already correct (the common single-company case).
  void setActiveFileNameBeforeFirstOpen(String fileName) {
    _dbFileName = fileName;
  }

  /// Runtime switch — a connection may already be open, so close it first.
  /// Call this when switching the active company on an already-running app.
  Future<Database> switchToFile(String fileName) async {
    _dbFileName = fileName;
    return reinitialize();
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbDir = await getApplicationSupportDirectory();
    _path = join(dbDir.path, _dbFileName);
    return await openDatabase(
      _path!,
      version: dbVersion,
      // WAL (M3): the default rollback journal leaves a bare file copy
      // torn if a write lands mid-copy. WAL + a checkpoint before every
      // copy (see BackupManager) makes the main file complete on its own.
      onConfigure: (db) async {
        await db.execute('PRAGMA journal_mode=WAL');
        await db.execute('PRAGMA synchronous=NORMAL');
      },
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  @visibleForTesting
  Future<void> createDbForTest(Database db, int version) =>
      _createDB(db, version);

  /// Point the shared helper at an already-open database (e.g. an in-memory
  /// sqflite_common_ffi one) so service classes can be exercised in unit tests
  /// without path_provider. Pass null in tearDown to clear it.
  @visibleForTesting
  static void setTestDatabase(Database? db) => _database = db;

  @visibleForTesting
  Future<void> upgradeDbForTest(Database db, int oldVersion, int newVersion) =>
      _upgradeDB(db, oldVersion, newVersion);

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE customers (
        id TEXT PRIMARY KEY,
        name TEXT,
        email TEXT,
        phone TEXT,
        address TEXT,
        gstin TEXT,
        business_name TEXT DEFAULT '',
        shipping_same_as_billing INTEGER DEFAULT 1,
        shipping_name TEXT DEFAULT '',
        shipping_phone TEXT DEFAULT '',
        shipping_address TEXT DEFAULT '',
        dob TEXT DEFAULT '',
        age INTEGER,
        gender TEXT DEFAULT '',
        custom_fields TEXT,
        state_code TEXT DEFAULT ''
      )
    ''');

    await db.execute('''
      CREATE TABLE products (
        id TEXT PRIMARY KEY,
        name TEXT,
        description TEXT,
        price REAL,
        stock INTEGER,
        hsncode TEXT,
        tax_rate INTEGER,
        type TEXT DEFAULT 'product',
        default_discount REAL DEFAULT 0,
        purchase_price REAL DEFAULT 0.0,
        alias_name TEXT,
        unit TEXT DEFAULT '',
        unlimited_stock INTEGER DEFAULT 0,
        price_includes_tax INTEGER DEFAULT 0,
        last_purchase_date TEXT,
        low_stock_limit INTEGER,
        uqc TEXT DEFAULT '',
        gst_category TEXT DEFAULT '',
        batch_tracking INTEGER DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE TABLE product_metadata (
        product_id TEXT PRIMARY KEY,
        storage_location TEXT,
        container_number TEXT,
        batch_number TEXT,
        expiry_date TEXT,
        manufacture_date TEXT,
        manufacture_name TEXT,
        supplier_name TEXT,
        sku_code TEXT,
        notes TEXT,
        mrp REAL
      )
    ''');

    await db.execute('''
      CREATE TABLE invoices (
        id TEXT PRIMARY KEY,
        customer_id TEXT,
        customer_name TEXT,
        customer_email TEXT,
        customer_phone TEXT,
        customer_address TEXT,
        customer_gstin TEXT,
        customer_business_name TEXT DEFAULT '',
        customer_shipping_same_as_billing INTEGER DEFAULT 1,
        customer_shipping_name TEXT DEFAULT '',
        customer_shipping_phone TEXT DEFAULT '',
        customer_shipping_address TEXT DEFAULT '',
        customer_dob TEXT DEFAULT '',
        customer_age INTEGER,
        customer_gender TEXT DEFAULT '',
        customer_custom_fields TEXT,
        date TEXT,
        notes TEXT,
        tax_rate REAL,
        type TEXT,
        currency_code TEXT DEFAULT 'INR',
        currency_symbol TEXT DEFAULT '₹',
        tax_mode TEXT DEFAULT 'global',
        deleted_at TEXT,
        upi_id TEXT,
        bank_account_id TEXT,
        due_date TEXT,
        quantity_label TEXT,
        additional_costs TEXT,
        previous_balance REAL DEFAULT 0.0,
        invoice_number TEXT,
        invoice_discount_type TEXT DEFAULT 'percent',
        invoice_discount_value REAL DEFAULT 0.0,
        invoice_title TEXT,
        hide_invoice_number INTEGER DEFAULT 0,
        custom_invoice_number TEXT,
        is_interstate INTEGER DEFAULT 0,
        custom_fields TEXT,
        status TEXT,
        converted_to_invoice_id TEXT,
        converted_from_invoice_id TEXT,
        original_invoice_id TEXT,
        original_invoice_number TEXT,
        original_invoice_date TEXT,
        return_reason TEXT,
        credit_settlement TEXT,
        is_draft INTEGER DEFAULT 0,
        private_notes TEXT,
        payment_qr_id TEXT,
        place_of_supply TEXT,
        reverse_charge INTEGER DEFAULT 0,
        total_amount REAL
      )
    ''');

    await db.execute('''
      CREATE TABLE invoice_items (
        id TEXT PRIMARY KEY,
        invoice_id TEXT,
        product_id TEXT,
        product_name TEXT,
        product_description TEXT,
        product_price REAL,
        product_tax_rate INTEGER,
        product_hsn_code TEXT,
        quantity REAL,
        discount REAL,
        unit_price REAL,
        extra_cost REAL,
        discount_per_unit INTEGER DEFAULT 0,
        discount_is_percent INTEGER DEFAULT 0,
        is_product_saved INTEGER DEFAULT 0,
        product_type TEXT DEFAULT 'product',
        product_purchase_price REAL DEFAULT 0.0,
        product_alias_name TEXT,
        product_unit TEXT DEFAULT '',
        unit TEXT,
        product_price_includes_tax INTEGER DEFAULT 0,
        description TEXT,
        line_metadata TEXT,
        restocked INTEGER DEFAULT 1,
        product_uqc TEXT DEFAULT '',
        product_gst_category TEXT DEFAULT '',
        batch_id TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        username TEXT UNIQUE,
        password TEXT,
        user_type TEXT,
        salt TEXT,
        password_changed INTEGER NOT NULL DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE TABLE company_info (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        address TEXT,
        phone TEXT,
        email TEXT,
        website TEXT,
        gstin TEXT,
        pan_number TEXT DEFAULT '',
        fssai_code TEXT DEFAULT '',
        country TEXT DEFAULT 'India'
      )
    ''');

    await db.execute('''
      CREATE TABLE settings (
        key TEXT PRIMARY KEY,
        value TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE _migration_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        version INTEGER,
        step TEXT,
        status TEXT,
        message TEXT,
        applied_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE invoice_payments (
        id               TEXT PRIMARY KEY,
        invoice_id       TEXT NOT NULL,
        invoice_number   TEXT NOT NULL,
        receipt_number   TEXT NOT NULL,
        amount_paid      REAL NOT NULL,
        tax_amount_paid  REAL NOT NULL DEFAULT 0,
        previously_paid  REAL NOT NULL DEFAULT 0,
        balance_after    REAL NOT NULL,
        date_paid        TEXT NOT NULL,
        payment_method   TEXT,
        notes            TEXT
      )
    ''');

    // Audit trail for deleted payments (L9, v65): who deleted what, when.
    // A hard delete plus an audit row — not a soft delete, which would
    // change every outstanding/paid aggregation that reads invoice_payments.
    await db.execute(_paymentDeletesTableSql);

    // product_metadata.supplier_name (above) is a pre-existing free-text
    // field. It is intentionally NOT reconciled with the normalized
    // `suppliers` table below — no fuzzy-match/reconciliation migration,
    // out of scope for this pass.
    await db.execute('''
      CREATE TABLE suppliers (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        business_name TEXT DEFAULT '',
        phone TEXT DEFAULT '',
        email TEXT DEFAULT '',
        address TEXT DEFAULT '',
        gstin TEXT DEFAULT '',
        notes TEXT DEFAULT '',
        deleted_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE purchase_bills (
        id TEXT PRIMARY KEY,
        supplier_id TEXT,
        supplier_name TEXT,
        bill_number TEXT,
        bill_date TEXT,
        notes TEXT,
        attachment_path TEXT,
        subtotal REAL DEFAULT 0.0,
        tax_amount REAL DEFAULT 0.0,
        total_amount REAL DEFAULT 0.0,
        deleted_at TEXT,
        created_at TEXT,
        is_draft INTEGER DEFAULT 0,
        supplier_gstin TEXT DEFAULT '',
        due_date TEXT,
        reverse_charge INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE purchase_bill_items (
        id TEXT PRIMARY KEY,
        bill_id TEXT,
        product_id TEXT,
        product_name TEXT,
        product_description TEXT,
        quantity REAL,
        cost_per_unit REAL,
        tax_rate REAL DEFAULT 0,
        cost_includes_tax INTEGER DEFAULT 0,
        line_total REAL,
        batch_id TEXT,
        batch_number TEXT,
        manufacture_date TEXT,
        expiry_date TEXT,
        mrp REAL,
        sale_price REAL,
        discount_percent REAL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE stock_transactions (
        id TEXT PRIMARY KEY,
        product_id TEXT NOT NULL,
        transaction_type TEXT NOT NULL,
        reference_id TEXT,
        quantity_change REAL NOT NULL,
        stock_before REAL NOT NULL,
        stock_after REAL NOT NULL,
        unit_cost REAL,
        transaction_date TEXT NOT NULL,
        notes TEXT,
        batch_id TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE supplier_payments (
        id TEXT PRIMARY KEY,
        bill_id TEXT NOT NULL,
        supplier_id TEXT,
        amount_paid REAL NOT NULL,
        previously_paid REAL NOT NULL DEFAULT 0,
        balance_after REAL NOT NULL,
        date_paid TEXT NOT NULL,
        payment_method TEXT,
        notes TEXT
      )
    ''');

    await db.execute(_cashLedgerTableSql);
    await db.execute(_cashLedgerHistoryTableSql);

    // Returns: stored customer credit balance from credit notes
    await db.execute('''
      CREATE TABLE customer_credits (
        id             TEXT PRIMARY KEY,
        customer_id    TEXT,
        customer_name  TEXT NOT NULL,
        currency_code  TEXT NOT NULL,
        source_type    TEXT NOT NULL,
        source_id      TEXT NOT NULL,
        amount         REAL NOT NULL,
        applied_amount REAL NOT NULL DEFAULT 0,
        created_at     TEXT NOT NULL
      )
    ''');

    // Returns: money paid back to a customer against a credit note
    await db.execute('''
      CREATE TABLE refunds (
        id                 TEXT PRIMARY KEY,
        credit_note_id     TEXT NOT NULL,
        credit_note_number TEXT NOT NULL,
        receipt_number     TEXT NOT NULL,
        amount             REAL NOT NULL,
        tax_amount         REAL NOT NULL DEFAULT 0,
        refund_method      TEXT,
        date_refunded      TEXT NOT NULL,
        notes              TEXT
      )
    ''');

    // Invoice photo attachments — files live under attachments/<db stem>/
    // <invoice id>/<file_name> (InvoiceAttachmentService).
    await db.execute(_invoiceAttachmentsTableSql);
    await db.execute(_invoiceAttachmentsIndexSql);

    // Batch-wise stock (BatchStockPlan.md)
    for (final sql in _productBatchesSql) {
      await db.execute(sql);
    }

    // Indexes
    await db.execute('CREATE INDEX idx_invoices_customer ON invoices(customer_name)');
    await db.execute('CREATE INDEX idx_invoices_date ON invoices(date)');
    await db.execute('CREATE INDEX idx_invoices_type ON invoices(type)');
    await db.execute('CREATE INDEX idx_customers_name ON customers(name)');
    await db.execute('CREATE INDEX idx_products_name ON products(name)');
    await db.execute('CREATE INDEX idx_invoice_items_invoice ON invoice_items(invoice_id)');
    await db.execute('CREATE INDEX idx_payments_invoice ON invoice_payments(invoice_id)');
    await db.execute('CREATE INDEX idx_payments_date ON invoice_payments(date_paid)');
    await db.execute('CREATE INDEX idx_suppliers_name ON suppliers(name)');
    await db.execute('CREATE INDEX idx_purchase_bills_date ON purchase_bills(bill_date)');
    await db.execute('CREATE INDEX idx_purchase_bills_supplier ON purchase_bills(supplier_id)');
    await db.execute('CREATE INDEX idx_purchase_bill_items_bill ON purchase_bill_items(bill_id)');
    await db.execute('CREATE INDEX idx_purchase_bill_items_product ON purchase_bill_items(product_id)');
    await db.execute('CREATE INDEX idx_stock_tx_product_date ON stock_transactions(product_id, transaction_date)');
    await db.execute('CREATE INDEX idx_supplier_payments_bill ON supplier_payments(bill_id)');
    await db.execute('CREATE INDEX idx_supplier_payments_supplier ON supplier_payments(supplier_id)');
    await db.execute('CREATE INDEX idx_inv_type_del_id ON invoices(type, deleted_at, id)');
    await db.execute('CREATE INDEX idx_inv_customer_id ON invoices(customer_id, type, date)');
    await db.execute('CREATE INDEX idx_inv_type_num ON invoices(type, invoice_number)');
    // M4 (v64): invoice numbers are unique per type. The plain index above
    // stays (other queries use it); this one enforces uniqueness.
    await db.execute(
      'CREATE UNIQUE INDEX idx_inv_type_num_unique ON invoices(type, invoice_number)');
    await db.execute('CREATE INDEX idx_inv_type_due ON invoices(type, due_date)');
    await db.execute(_invoiceDateIndexSql);
    await db.execute('CREATE INDEX idx_products_name_nc ON products(name COLLATE NOCASE)');
    await db.execute('CREATE INDEX idx_customers_name_nc ON customers(name COLLATE NOCASE)');
    await db.execute('CREATE INDEX idx_customers_email ON customers(email)');
    await db.execute('CREATE INDEX idx_customers_phone ON customers(phone)');
    await db.execute('CREATE INDEX idx_cash_ledger_date ON cash_ledger(date_time)');
    await db.execute('CREATE INDEX idx_cash_ledger_history_entry ON cash_ledger_history(entry_id)');
    await db.execute('CREATE INDEX idx_cash_ledger_history_action ON cash_ledger_history(action, changed_at)');
    await db.execute('CREATE INDEX idx_customer_credits_customer ON customer_credits(customer_id, currency_code)');
    await db.execute('CREATE INDEX idx_customer_credits_source ON customer_credits(source_id)');
    await db.execute('CREATE INDEX idx_refunds_credit_note ON refunds(credit_note_id)');
    await db.execute('CREATE INDEX idx_refunds_date ON refunds(date_refunded)');

    // Insert dummy company info
    await db.insert('company_info', {
      'name': seedCompanyName,
      'address': '123 Street \nCity, State 12345',
      'phone': seedCompanyPhone,
      'email': seedCompanyEmail,
      'website': 'www.yourcompany.com',
      'gstin': ''
    });

    // Insert default admin user with salted hash
    final salt = PasswordUtils.generateSalt();
    final hashedPw = PasswordUtils.hashWithSalt('admin', salt);
    await db.insert('users', {
      'id': 'user-001',
      'username': 'admin',
      'password': hashedPw,
      'user_type': 'admin',
      'salt': salt,
      'password_changed': 0,
    });

    // Insert default template
    await db.insert('settings', {'key': 'invoice_template', 'value': 'classic'});

    // Insert default currency
    await db.insert('settings', {'key': 'currency', 'value': 'INR'});

    // Returns: credit / debit note number prefixes
    await db.insert('settings', {'key': 'credit_note_prefix', 'value': 'CN-'});
    await db.insert('settings', {'key': 'debit_note_prefix', 'value': 'DN-'});
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    AppLogger.d(_tag, 'Upgrading database from $oldVersion to $newVersion');

    // Ensure migration log table exists before logging anything
    await db.execute('''
      CREATE TABLE IF NOT EXISTS _migration_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        version INTEGER,
        step TEXT,
        status TEXT,
        message TEXT,
        applied_at TEXT
      )
    ''');

    if (oldVersion < 5) {
      await _runMigrationStep(db, 5, 'add_currency_columns', () async {
        await db.execute(
          "ALTER TABLE invoices ADD COLUMN currency_code TEXT DEFAULT 'INR'",
        );
        await db.execute(
          "ALTER TABLE invoices ADD COLUMN currency_symbol TEXT DEFAULT '₹'",
        );
        await db.insert(
          'settings',
          {'key': 'currency', 'value': 'INR'},
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );
      });
    }

    if (oldVersion < 6) {
      await _runMigrationStep(db, 6, 'add_tax_mode_column', () async {
        await db.execute(
          "ALTER TABLE invoices ADD COLUMN tax_mode TEXT DEFAULT 'global'",
        );
      });
    }

    if (oldVersion < 7) {
      await _runMigrationStep(db, 7, 'hash_plain_passwords', () async {
        final users = await db.query('users');
        for (final user in users) {
          final plainPw = user['password'] as String;
          if (plainPw.length != 64) {
            await db.update(
              'users',
              {'password': PasswordUtils.hash(plainPw)},
              where: 'id = ?',
              whereArgs: [user['id']],
            );
          }
        }
      });
    }

    if (oldVersion < 8) {
      await _runMigrationStep(db, 8, 'add_salt_and_password_changed', () async {
        await db.execute(
          'ALTER TABLE users ADD COLUMN salt TEXT',
        );
        await db.execute(
          'ALTER TABLE users ADD COLUMN password_changed INTEGER NOT NULL DEFAULT 1',
        );
        // Force admin to reset password on next login
        await db.execute(
          "UPDATE users SET password_changed = 0 WHERE username = 'admin'",
        );
      });

      await _runMigrationStep(db, 8, 'add_deleted_at_column', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN deleted_at TEXT',
        );
      });

      await _runMigrationStep(db, 8, 'add_indexes', () async {
        await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_invoices_customer ON invoices(customer_name)',
        );
        await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_invoices_date ON invoices(date)',
        );
        await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_invoices_type ON invoices(type)',
        );
        await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_customers_name ON customers(name)',
        );
        await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_products_name ON products(name)',
        );
        await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_invoice_items_invoice ON invoice_items(invoice_id)',
        );
      });
    }

    if (oldVersion < 9) {
      await _runMigrationStep(db, 9, 'create_invoice_payments_table', () async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS invoice_payments (
            id               TEXT PRIMARY KEY,
            invoice_id       TEXT NOT NULL,
            invoice_number   TEXT NOT NULL,
            receipt_number   TEXT NOT NULL,
            amount_paid      REAL NOT NULL,
            tax_amount_paid  REAL NOT NULL DEFAULT 0,
            previously_paid  REAL NOT NULL DEFAULT 0,
            balance_after    REAL NOT NULL,
            date_paid        TEXT NOT NULL,
            payment_method   TEXT,
            notes            TEXT
          )
        ''');
        await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_payments_invoice ON invoice_payments(invoice_id)',
        );
        await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_payments_date ON invoice_payments(date_paid)',
        );
      });
    }

    if (oldVersion < 10) {
      await _runMigrationStep(db, 10, 'add_upi_id_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN upi_id TEXT',
        );
      });
    }

    if (oldVersion < 11) {
      await _runMigrationStep(db, 11, 'add_due_date_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN due_date TEXT',
        );
      });
    }

    if (oldVersion < 12) {
      await _runMigrationStep(db, 12, 'add_unit_price_to_invoice_items', () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN unit_price REAL',
        );
      });
    }

    if (oldVersion < 13) {
      await _runMigrationStep(db, 13, 'add_extra_cost_to_invoice_items', () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN extra_cost REAL',
        );
      });
      await _runMigrationStep(db, 13, 'add_quantity_label_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN quantity_label TEXT',
        );
      });
    }

    if (oldVersion < 14) {
      await _runMigrationStep(db, 14, 'add_discount_per_unit_to_invoice_items', () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN discount_per_unit INTEGER DEFAULT 0',
        );
      });
    }

    if (oldVersion < 15) {
      await _runMigrationStep(db, 15, 'add_additional_costs_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN additional_costs TEXT',
        );
      });
    }

    if (oldVersion < 16) {
      await _runMigrationStep(db, 16, 'add_business_name_to_customers', () async {
        await db.execute(
          "ALTER TABLE customers ADD COLUMN business_name TEXT DEFAULT ''",
        );
      });
      await _runMigrationStep(db, 16, 'add_customer_business_name_to_invoices', () async {
        await db.execute(
          "ALTER TABLE invoices ADD COLUMN customer_business_name TEXT DEFAULT ''",
        );
      });
      await _runMigrationStep(db, 16, 'add_country_to_company_info', () async {
        await db.execute(
          "ALTER TABLE company_info ADD COLUMN country TEXT DEFAULT 'India'",
        );
      });
    }

    if (oldVersion < 17) {
      await _runMigrationStep(db, 17, 'add_is_product_saved_to_invoice_items', () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN is_product_saved INTEGER DEFAULT 0',
        );
      });
    }

    if (oldVersion < 18) {
      await _runMigrationStep(db, 18, 'add_type_to_products', () async {
        await db.execute(
          "ALTER TABLE products ADD COLUMN type TEXT DEFAULT 'product'",
        );
      });
      await _runMigrationStep(db, 18, 'add_product_type_to_invoice_items', () async {
        await db.execute(
          "ALTER TABLE invoice_items ADD COLUMN product_type TEXT DEFAULT 'product'",
        );
      });
    }

    if (oldVersion < 19) {
      await _runMigrationStep(db, 19, 'add_default_discount_to_products', () async {
        await db.execute(
          'ALTER TABLE products ADD COLUMN default_discount REAL DEFAULT 0',
        );
      });
    }

    if (oldVersion < 20) {
      await _runMigrationStep(db, 20, 'add_bank_account_id_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN bank_account_id TEXT',
        );
      });
    }

    if (oldVersion < 21) {
      await _runMigrationStep(db, 21, 'add_previous_balance_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN previous_balance REAL DEFAULT 0.0',
        );
      });
    }

    if (oldVersion < 24) {
      await _runMigrationStep(
          db, 22, 'add_pan_number_to_company_info', () async {
        await db.execute(
          "ALTER TABLE company_info ADD COLUMN pan_number TEXT DEFAULT ''",
        );
      });
    }

    if (oldVersion < 25) {
      await _runMigrationStep(db, 23, 'add_invoice_number_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN invoice_number TEXT',
        );
      });
    }

    if (oldVersion < 26) {
      await _runMigrationStep(db, 24, 'add_purchase_price_to_products', () async {
        await db.execute(
          'ALTER TABLE products ADD COLUMN purchase_price REAL DEFAULT 0.0',
        );
      });
      await _runMigrationStep(
          db, 25, 'add_product_purchase_price_to_invoice_items', () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN product_purchase_price REAL DEFAULT 0.0',
        );
      });
    }

    if (oldVersion < 30)
    {
      await _runMigrationStep(db, 30, 'add_unit_to_products', () async {
        await db.execute(
          "ALTER TABLE products ADD COLUMN unit TEXT DEFAULT ''",
        );
      });
      await _runMigrationStep(
          db, 30, 'add_product_unit_to_invoice_items', () async {
        await db.execute(
          "ALTER TABLE invoice_items ADD COLUMN product_unit TEXT DEFAULT ''",
        );
      });
      await _runMigrationStep(db, 30, 'add_unit_override_to_invoice_items',
          () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN unit TEXT',
        );
      });
    }

    if(oldVersion < 32)
    {
      await _runMigrationStep(db, 32, 'add_alias_name_to_products', () async {
        await db.execute(
          'ALTER TABLE products ADD COLUMN alias_name TEXT',
        );
      });
      await _runMigrationStep(
          db, 32, 'add_product_alias_name_to_invoice_items', () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN product_alias_name TEXT',
        );
      });
    }

    if (oldVersion < 34) {
      await _runMigrationStep(db, 34, 'add_invoice_title_to_invoices',
          () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN invoice_title TEXT',
        );
      });
      await _runMigrationStep(db, 34, 'add_unlimited_stock_to_products',
          () async {
        await db.execute(
          'ALTER TABLE products ADD COLUMN unlimited_stock INTEGER DEFAULT 0',
        );
      });
    }

    if (oldVersion < 35) {
      await _runMigrationStep(db, 35, 'create_product_metadata_table',
          () async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS product_metadata (
            product_id TEXT PRIMARY KEY,
            storage_location TEXT,
            container_number TEXT,
            batch_number TEXT,
            expiry_date TEXT,
            manufacture_date TEXT,
            supplier_name TEXT,
            sku_code TEXT,
            notes TEXT
          )
        ''');
      });
    }

    if (oldVersion < 37) {
      // invoice_items had PRIMARY KEY (invoice_id, product_id), which blocked
      // adding the same product twice to one invoice (allow_duplicate_invoice_items
      // setting). SQLite can't drop a PK via ALTER, so rebuild the table.
      await _runMigrationStep(db, 37, 'add_id_pk_to_invoice_items',
          () async {
        await db.execute('ALTER TABLE invoice_items RENAME TO invoice_items_old');
        await db.execute('''
          CREATE TABLE invoice_items (
            id TEXT PRIMARY KEY,
            invoice_id TEXT,
            product_id TEXT,
            product_name TEXT,
            product_description TEXT,
            product_price REAL,
            product_tax_rate INTEGER,
            product_hsn_code TEXT,
            quantity REAL,
            discount REAL,
            unit_price REAL,
            extra_cost REAL,
            discount_per_unit INTEGER DEFAULT 0,
            is_product_saved INTEGER DEFAULT 0,
            product_type TEXT DEFAULT 'product',
            product_purchase_price REAL DEFAULT 0.0,
            product_alias_name TEXT,
            product_unit TEXT DEFAULT '',
            unit TEXT
          )
        ''');
        await db.execute('''
          INSERT INTO invoice_items SELECT
            lower(hex(randomblob(16))),
            invoice_id, product_id, product_name, product_description, product_price,
            product_tax_rate, product_hsn_code, quantity, discount, unit_price, extra_cost,
            discount_per_unit, is_product_saved, product_type, product_purchase_price,
            product_alias_name, product_unit, unit
          FROM invoice_items_old
        ''');
        await db.execute('DROP TABLE invoice_items_old');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_invoice_items_invoice ON invoice_items(invoice_id)');
      });
    }

    if (oldVersion < 38) {
      await _runMigrationStep(db, 38, 'add_fssai_code_to_company_info', () async {
        await db.execute(
          "ALTER TABLE company_info ADD COLUMN fssai_code TEXT DEFAULT ''",
        );
      });
    }

    if (oldVersion < 38) {
      await _runMigrationStep(db, 38, 'add_price_includes_tax_to_products', () async {
        await db.execute(
          "ALTER TABLE products ADD COLUMN price_includes_tax INTEGER DEFAULT 0",
        );
      });
      await _runMigrationStep(
          db, 38, 'add_product_price_includes_tax_to_invoice_items', () async {
        await db.execute(
          "ALTER TABLE invoice_items ADD COLUMN product_price_includes_tax INTEGER DEFAULT 0",
        );
      });
    }

    if(oldVersion < 39)
    {
      await _runMigrationStep(
          db, 39, 'add_invoice_discount_to_invoices', () async {
        await db.execute(
          "ALTER TABLE invoices ADD COLUMN invoice_discount_type TEXT DEFAULT 'percent'",
        );
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN invoice_discount_value REAL DEFAULT 0.0',
        );
      });
    }

    if (oldVersion < 40) {
      await _runMigrationStep(
          db, 40, 'add_custom_invoice_number_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN hide_invoice_number INTEGER DEFAULT 0',
        );
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN custom_invoice_number TEXT',
        );
      });
    }

    if (oldVersion < 41) {
      await _runMigrationStep(db, 41, 'backfill_onboarding_completed', () async {
        // The first-login onboarding wizard shipped without a backfill, so
        // every upgrading user would be forced through it. If no account is
        // still on a forced default password, the app was already set up the
        // long way before the wizard existed — mark onboarding done. An
        // install still carrying a default-password account (fresh seed, or
        // an upgrade where admin/admin was never changed) falls through and
        // gets the wizard. Username isn't checked — it's user-editable.
        final unchanged = Sqflite.firstIntValue(await db.rawQuery(
              'SELECT COUNT(*) FROM users WHERE password_changed = 0',
            )) ??
            0;
        if (unchanged == 0) {
          await db.insert(
            'settings',
            {'key': 'onboarding_completed', 'value': 'true'},
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
      });
    }

    if (oldVersion < 42) {
      // Per-line description entered while building the invoice. Kept separate
      // from product_description (the product's own text, snapshotted at
      // invoice time) so editing a line never touches the product catalogue.
      // NULL on every pre-v42 row, which reads back as "no description" and
      // prints exactly as those invoices always did.
      await _runMigrationStep(
          db, 42, 'add_description_to_invoice_items', () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN description TEXT',
        );
      });
    }

    if (oldVersion < 43) {
      // India interstate-supply flag. Drives IGST vs CGST/SGST display only —
      // no effect on totals. NULL/0 on every pre-v43 row = intrastate, prints
      // exactly as before.
      await _runMigrationStep(db, 43, 'add_is_interstate_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN is_interstate INTEGER DEFAULT 0',
        );
      });
    }

    if (oldVersion < 47) {
      // Moved here from v44/v45/v46 — this client's deployed DB already had
      // its own (different) migrations at those version numbers, so gating
      // on oldVersion < 44/45/46 would silently never run for them (their
      // oldVersion is already past those gates). Consolidated under a single
      // fresh version so it actually applies on next upgrade regardless of
      // what their v44-46 previously contained.

      // JSON snapshot of the product's metadata (storage location, batch/
      // container number, expiry/manufacture date, supplier, SKU, notes) taken
      // when the line is added, so it can print on the Grid Classic PDF and
      // stay frozen. NULL on every pre-v47 row = no metadata, prints as before.
      await _runMigrationStep(
          db, 47, 'add_line_metadata_to_invoice_items', () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN line_metadata TEXT',
        );
      });

      // User-defined custom fields (e.g. Vehicle No, Delivery Note), filled
      // per invoice. JSON list of CustomFieldValue. NULL on every pre-v47
      // row = none filled, prints exactly as before.
      await _runMigrationStep(db, 47, 'add_custom_fields_to_invoices', () async {
        await db.execute(
          'ALTER TABLE invoices ADD COLUMN custom_fields TEXT',
        );
      });

      // Manufacturer name for a product (alongside manufacture date). NULL on
      // every pre-v47 row.
      await _runMigrationStep(
          db, 47, 'add_manufacture_name_to_product_metadata', () async {
        await db.execute(
          'ALTER TABLE product_metadata ADD COLUMN manufacture_name TEXT',
        );
      });
    }

    if (oldVersion < 48) {
      // Performance indexes (Issues.md #37) — list pages, customer filter,
      // previous balance, next invoice number, due/overdue, NOCASE name
      // sorts, import duplicate checks.
      await _runMigrationStep(db, 48, 'add_performance_indexes', () async {
        for (final sql in _performanceIndexes) {
          await db.execute(sql);
        }
      });
    }

    if (oldVersion < 49) {
      // Quotation lifecycle status + quote<->invoice links. NULL on every
      // pre-v49 row = no status (read as 'draft') and no link, behaves
      // exactly as before.
      await _runMigrationStep(
          db, 49, 'add_quotation_status_and_links', () async {
        await db.execute('ALTER TABLE invoices ADD COLUMN status TEXT');
        await db.execute(
            'ALTER TABLE invoices ADD COLUMN converted_to_invoice_id TEXT');
        await db.execute(
            'ALTER TABLE invoices ADD COLUMN converted_from_invoice_id TEXT');
      });
    }

    if (oldVersion < 50) {
      // Percentage line-item discount. Default 0 → every existing line keeps
      // its amount-based discount.
      await _runMigrationStep(
          db, 50, 'add_discount_is_percent_to_invoice_items', () async {
        await db.execute(
            'ALTER TABLE invoice_items ADD COLUMN discount_is_percent INTEGER DEFAULT 0');
      });
    }

    if (oldVersion < 51) {
      // Cash / UPI-Bank exchange ledger (CashUpiExchangeImplementationPlan.md).
      await _runMigrationStep(db, 51, 'create_cash_ledger', () async {
        await db.execute(_cashLedgerTableSql
            .replaceFirst('CREATE TABLE', 'CREATE TABLE IF NOT EXISTS'));
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_cash_ledger_date ON cash_ledger(date_time)');
      });

      // Per-product low-stock limit. NULL = default (10).
      await _runMigrationStep(db, 51, 'add_low_stock_limit_to_products', () async {
        await db.execute('ALTER TABLE products ADD COLUMN low_stock_limit INTEGER');
      });
    }

    if (oldVersion < 52) {
      // Cash ledger edit log: real entry time, a history of old versions
      // (edits and deletes), and created_by as a user id instead of a
      // username. Separate steps: a "duplicate column" skip (table made by
      // the v51 step with the current SQL) mustn't skip the others.
      await _runMigrationStep(db, 52, 'add_created_at_to_cash_ledger', () async {
        await db.execute('ALTER TABLE cash_ledger ADD COLUMN created_at TEXT');
      });
      await _runMigrationStep(db, 52, 'create_cash_ledger_history', () async {
        await db.execute(_cashLedgerHistoryTableSql
            .replaceFirst('CREATE TABLE', 'CREATE TABLE IF NOT EXISTS'));
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_cash_ledger_history_entry ON cash_ledger_history(entry_id)');
        // Deleted-entries list: one page, newest first, without a scan.
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_cash_ledger_history_action ON cash_ledger_history(action, changed_at)');
      });
      // Usernames of users that no longer exist stay as they are and match
      // no id, so only admins can change those rows.
      await _runMigrationStep(db, 52, 'cash_ledger_created_by_user_id', () async {
        await db.execute(
            'UPDATE cash_ledger SET created_by = (SELECT id FROM users '
            'WHERE users.username = cash_ledger.created_by) '
            'WHERE created_by IN (SELECT username FROM users)');
      });
      // Test builds (test-v1.3.3) reached v51 with the cash-upi numbering,
      // which never had the v50 percent-discount step. Duplicate column → skip.
      await _runMigrationStep(
          db, 52, 'add_discount_is_percent_to_invoice_items', () async {
        await db.execute(
            'ALTER TABLE invoice_items ADD COLUMN discount_is_percent INTEGER DEFAULT 0');
      });
    }

    if (oldVersion < 53) {
      // Purchase bills / suppliers / stock tracking. Was v41/v42, then v52/v53
      // on the feature branch; renumbered after merging main (which claimed
      // v41-v52, cash ledger at v51/v52). Every step is idempotent.
      await _runMigrationStep(
          db, 53, 'create_purchase_bills_suppliers_tables', () async {
        // product_metadata.supplier_name is a pre-existing free-text field,
        // intentionally not reconciled with this new normalized table.
        await db.execute('''
          CREATE TABLE IF NOT EXISTS suppliers (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            business_name TEXT DEFAULT '',
            phone TEXT DEFAULT '',
            email TEXT DEFAULT '',
            address TEXT DEFAULT '',
            gstin TEXT DEFAULT '',
            notes TEXT DEFAULT '',
            deleted_at TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE IF NOT EXISTS purchase_bills (
            id TEXT PRIMARY KEY,
            supplier_id TEXT,
            supplier_name TEXT,
            bill_number TEXT,
            bill_date TEXT,
            notes TEXT,
            attachment_path TEXT,
            subtotal REAL DEFAULT 0.0,
            tax_amount REAL DEFAULT 0.0,
            total_amount REAL DEFAULT 0.0,
            deleted_at TEXT,
            created_at TEXT,
            is_draft INTEGER DEFAULT 0
          )
        ''');
        await db.execute('''
          CREATE TABLE IF NOT EXISTS purchase_bill_items (
            id TEXT PRIMARY KEY,
            bill_id TEXT,
            product_id TEXT,
            product_name TEXT,
            product_description TEXT,
            quantity REAL,
            cost_per_unit REAL,
            tax_rate REAL DEFAULT 0,
            cost_includes_tax INTEGER DEFAULT 0,
            line_total REAL
          )
        ''');
        await db.execute('''
          CREATE TABLE IF NOT EXISTS stock_transactions (
            id TEXT PRIMARY KEY,
            product_id TEXT NOT NULL,
            transaction_type TEXT NOT NULL,
            reference_id TEXT,
            quantity_change REAL NOT NULL,
            stock_before REAL NOT NULL,
            stock_after REAL NOT NULL,
            unit_cost REAL,
            transaction_date TEXT NOT NULL,
            notes TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE IF NOT EXISTS supplier_payments (
            id TEXT PRIMARY KEY,
            bill_id TEXT NOT NULL,
            supplier_id TEXT,
            amount_paid REAL NOT NULL,
            previously_paid REAL NOT NULL DEFAULT 0,
            balance_after REAL NOT NULL,
            date_paid TEXT NOT NULL,
            payment_method TEXT,
            notes TEXT
          )
        ''');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_suppliers_name ON suppliers(name)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_purchase_bills_date ON purchase_bills(bill_date)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_purchase_bills_supplier ON purchase_bills(supplier_id)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_purchase_bill_items_bill ON purchase_bill_items(bill_id)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_purchase_bill_items_product ON purchase_bill_items(product_id)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_stock_tx_product_date ON stock_transactions(product_id, transaction_date)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_supplier_payments_bill ON supplier_payments(bill_id)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_supplier_payments_supplier ON supplier_payments(supplier_id)');
      });

      // D2: products.stock stays INTEGER (rounds) while purchase_bill_items
      // .quantity / stock_transactions.quantity_change stay REAL, preserving
      // full precision in the audit trail even though the stock counter rounds.
      await _runMigrationStep(db, 53, 'add_last_purchase_date_to_products',
          () async {
        await db.execute(
          'ALTER TABLE products ADD COLUMN last_purchase_date TEXT',
        );
      });

      await _runMigrationStep(
          db, 53, 'add_cost_includes_tax_to_purchase_bill_items', () async {
        await db.execute(
          'ALTER TABLE purchase_bill_items ADD COLUMN cost_includes_tax INTEGER DEFAULT 0',
        );
      });

      // Re-run of main's v42 step: DBs that ran this branch's old v42 skipped
      // it. Duplicate column is tolerated by _runMigrationStep.
      await _runMigrationStep(
          db, 53, 'add_description_to_invoice_items', () async {
        await db.execute(
          'ALTER TABLE invoice_items ADD COLUMN description TEXT',
        );
      });

      // Draft purchase bills don't touch stock; 0 = final. Was its own v53
      // on the feature branch (dev DBs at v52 lacked it). New DBs already
      // have it from the CREATE above → duplicate column → skipped.
      await _runMigrationStep(
          db, 53, 'add_is_draft_to_purchase_bills', () async {
        await db.execute(
          'ALTER TABLE purchase_bills ADD COLUMN is_draft INTEGER DEFAULT 0',
        );
      });
    }

    if (oldVersion < 54) {
      // Re-run of main's v51/v52 steps: dev DBs and backups of the purchase
      // branch were already at v53 (its old numbering) without the cash
      // ledger, so they skipped both. All idempotent; no-op for main's DBs.
      // created_by migration not re-run — those DBs have no ledger rows yet.
      await _runMigrationStep(db, 54, 'create_cash_ledger', () async {
        await db.execute(_cashLedgerTableSql
            .replaceFirst('CREATE TABLE', 'CREATE TABLE IF NOT EXISTS'));
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_cash_ledger_date ON cash_ledger(date_time)');
      });
      await _runMigrationStep(db, 54, 'add_low_stock_limit_to_products', () async {
        await db.execute('ALTER TABLE products ADD COLUMN low_stock_limit INTEGER');
      });
      await _runMigrationStep(db, 54, 'add_created_at_to_cash_ledger', () async {
        await db.execute('ALTER TABLE cash_ledger ADD COLUMN created_at TEXT');
      });
      await _runMigrationStep(db, 54, 'create_cash_ledger_history', () async {
        await db.execute(_cashLedgerHistoryTableSql
            .replaceFirst('CREATE TABLE', 'CREATE TABLE IF NOT EXISTS'));
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_cash_ledger_history_entry ON cash_ledger_history(entry_id)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_cash_ledger_history_action ON cash_ledger_history(action, changed_at)');
      });
    }

    // v49–v54 are taken on main (quotation status, % line discount, cash
    // ledger, purchase bills), so this branch uses v55 — see
    // CustomerDemographicsAndShippingAddressPlan.md.
    if (oldVersion < 55) {
      // Shipping address, age/DOB/gender and user-defined custom fields on
      // customers, plus the matching invoice snapshot columns. Defaults keep
      // every existing customer "same as billing", so old invoices print
      // exactly as before.
      const columns = [
        ('shipping_same_as_billing', 'INTEGER DEFAULT 1'),
        ('shipping_name', "TEXT DEFAULT ''"),
        ('shipping_phone', "TEXT DEFAULT ''"),
        ('shipping_address', "TEXT DEFAULT ''"),
        ('dob', "TEXT DEFAULT ''"),
        ('age', 'INTEGER'),
        ('gender', "TEXT DEFAULT ''"),
        ('custom_fields', 'TEXT'),
      ];
      for (final (name, type) in columns) {
        await _runMigrationStep(db, 55, 'add_${name}_to_customers', () async {
          await db.execute('ALTER TABLE customers ADD COLUMN $name $type');
        });
        await _runMigrationStep(
            db, 55, 'add_customer_${name}_to_invoices', () async {
          await db.execute(
              'ALTER TABLE invoices ADD COLUMN customer_$name $type');
        });
      }
    }
    if (oldVersion < 56) {
      // (Was v47 on the returns branch — renumbered on merging main, whose v47
      // is the custom-fields re-run. All steps are idempotent, so branch dev DBs
      // already at old-v47 just log them as already applied.)
      // Return management. Credit / Debit Notes are stored as invoices rows with
      // type IN ('Credit Note','Debit Note') — like Quotation/Receipt already
      // are. New columns are NULL on every pre-v56 row and only meaningful for
      // those types, so every existing "type = 'Invoice'" query is unchanged.
      await _runMigrationStep(db, 56, 'add_return_fields_to_invoices', () async {
        await db.execute(
            'ALTER TABLE invoices ADD COLUMN original_invoice_id TEXT');
        await db.execute(
            'ALTER TABLE invoices ADD COLUMN original_invoice_number TEXT');
        await db.execute(
            'ALTER TABLE invoices ADD COLUMN original_invoice_date TEXT');
        await db.execute('ALTER TABLE invoices ADD COLUMN return_reason TEXT');
        await db
            .execute('ALTER TABLE invoices ADD COLUMN credit_settlement TEXT');
      });

      // Per-line "return to sellable stock" flag on a credit note's items.
      // DEFAULT 1 so a plain invoice/quotation row reads back unchanged.
      await _runMigrationStep(
          db, 56, 'add_restocked_to_invoice_items', () async {
        await db.execute(
            'ALTER TABLE invoice_items ADD COLUMN restocked INTEGER DEFAULT 1');
      });

      await _runMigrationStep(db, 56, 'create_customer_credits_table', () async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS customer_credits (
            id             TEXT PRIMARY KEY,
            customer_id    TEXT,
            customer_name  TEXT NOT NULL,
            currency_code  TEXT NOT NULL,
            source_type    TEXT NOT NULL,
            source_id      TEXT NOT NULL,
            amount         REAL NOT NULL,
            applied_amount REAL NOT NULL DEFAULT 0,
            created_at     TEXT NOT NULL
          )
        ''');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_customer_credits_customer ON customer_credits(customer_id, currency_code)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_customer_credits_source ON customer_credits(source_id)');
      });

      await _runMigrationStep(db, 56, 'create_refunds_table', () async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS refunds (
            id                 TEXT PRIMARY KEY,
            credit_note_id     TEXT NOT NULL,
            credit_note_number TEXT NOT NULL,
            receipt_number     TEXT NOT NULL,
            amount             REAL NOT NULL,
            tax_amount         REAL NOT NULL DEFAULT 0,
            refund_method      TEXT,
            date_refunded      TEXT NOT NULL,
            notes              TEXT
          )
        ''');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_refunds_credit_note ON refunds(credit_note_id)');
        await db.execute(
            'CREATE INDEX IF NOT EXISTS idx_refunds_date ON refunds(date_refunded)');
      });

      await _runMigrationStep(db, 56, 'seed_return_prefixes', () async {
        await db.insert('settings', {'key': 'credit_note_prefix', 'value': 'CN-'},
            conflictAlgorithm: ConflictAlgorithm.ignore);
        await db.insert('settings', {'key': 'debit_note_prefix', 'value': 'DN-'},
            conflictAlgorithm: ConflictAlgorithm.ignore);
      });
    }

    if (oldVersion < 57) {
      // Save Draft (branch invoice-save-draft-option, was v48 there): drafts
      // have no invoice_number until finalized and stay out of revenue / tax /
      // stock. NULL/0 on every existing row = final.
      final hasIsDraft = (await db.rawQuery('PRAGMA table_info(invoices)'))
          .any((c) => c['name'] == 'is_draft');
      if (!hasIsDraft) {
        await _runMigrationStep(db, 57, 'add_is_draft_to_invoices', () async {
          await db.execute(
            'ALTER TABLE invoices ADD COLUMN is_draft INTEGER DEFAULT 0',
          );
        });
      } else {
        // Already has it = a dev DB that ran the branch's v48, so it skipped
        // main's v48 indexes — add them now (IF NOT EXISTS).
        await _runMigrationStep(db, 57, 'rerun_performance_indexes', () async {
          for (final sql in _performanceIndexes) {
            await db.execute(sql);
          }
        });
      }
    }

    if (oldVersion < 58) {
      // Private notes: in-app only, never rendered on any PDF / receipt.
      await _runMigrationStep(db, 58, 'add_private_notes_to_invoices', () async {
        await db.execute('ALTER TABLE invoices ADD COLUMN private_notes TEXT');
      });
    }

    if (oldVersion < 59) {
      await _runMigrationStep(db, 59, 'create_invoice_attachments_table', () async {
        await db.execute(_invoiceAttachmentsTableSql);
        await db.execute(_invoiceAttachmentsIndexSql);
      });
    }

    if (oldVersion < 60) {
      await _runMigrationStep(db, 60, 'add_payment_qr_id_to_invoices', () async {
        await db.execute('ALTER TABLE invoices ADD COLUMN payment_qr_id TEXT');
      });
    }

    // GSTR-1 prerequisites: customer state, place of supply, reverse charge,
    // UQC and nil/exempt/non-GST category (Gstr1ExportPlan.md Part B).
    if (oldVersion < 61) {
      for (final (step, sql) in const [
        ('add_state_code_to_customers',
            "ALTER TABLE customers ADD COLUMN state_code TEXT DEFAULT ''"),
        ('add_place_of_supply_to_invoices',
            'ALTER TABLE invoices ADD COLUMN place_of_supply TEXT'),
        ('add_reverse_charge_to_invoices',
            'ALTER TABLE invoices ADD COLUMN reverse_charge INTEGER DEFAULT 0'),
        ('add_uqc_to_products',
            "ALTER TABLE products ADD COLUMN uqc TEXT DEFAULT ''"),
        ('add_gst_category_to_products',
            "ALTER TABLE products ADD COLUMN gst_category TEXT DEFAULT ''"),
        ('add_product_uqc_to_invoice_items',
            "ALTER TABLE invoice_items ADD COLUMN product_uqc TEXT DEFAULT ''"),
        ('add_product_gst_category_to_invoice_items',
            "ALTER TABLE invoice_items ADD COLUMN product_gst_category TEXT DEFAULT ''"),
      ]) {
        await _runMigrationStep(db, 61, step, () => db.execute(sql));
      }
      // Registered customers: state = GSTIN digits 1–2. (Guard: minimal
      // test fixtures have a customers table without gstin.)
      final hasGstin = (await db.rawQuery('PRAGMA table_info(customers)'))
          .any((c) => c['name'] == 'gstin');
      if (hasGstin) {
        await _runMigrationStep(db, 61, 'backfill_customer_state_code', () async {
          final rows = await db.query('customers', columns: ['id', 'gstin']);
          for (final r in rows) {
            final code = GstUtils.stateCodeFromGstin(r['gstin'] as String?);
            if (code != null) {
              await db.update('customers', {'state_code': code},
                  where: 'id = ?', whereArgs: [r['id']]);
            }
          }
        });
      }
    }

    if (oldVersion < 62) await _upgradeTo62(db);

    // MRP for a product (MrpColumnPlan.md). NULL on every pre-v63 row.
    if (oldVersion < 63) {
      await _runMigrationStep(db, 63, 'add_mrp_to_product_metadata',
          () => db.execute('ALTER TABLE product_metadata ADD COLUMN mrp REAL'));
      // Landscape now applies to every template, not only Grid Classic: an
      // old "on" left over from Grid Classic would turn other templates.
      await _runMigrationStep(db, 63, 'reset_pdf_landscape_unless_grid_classic',
          () => db.execute('''
            UPDATE settings SET value = 'false' WHERE key = 'pdf_landscape'
              AND COALESCE((SELECT value FROM settings WHERE key = 'invoice_template'), 'classic') != 'gridClassic'
          '''));
    }

    // Batch-wise stock (BatchStockPlan.md). Schema only: batches are created
    // when the user turns the mode on, never here.
    if (oldVersion < 64) await _upgradeTo64(db);
    // Stored invoice total (StoredInvoiceTotalPlan.md). 65 and 66 belong to
    // the bookshop-client branch.
    if (oldVersion < 67) await _upgradeTo67(db);

    // v68 (audit fixes): upstream took v67 for the stored invoice total,
    // so the payment-delete audit table moves to v68. The MRP column and
    // the batch schema are ensured again here (duplicates are logged as
    // skipped) so a database created by an earlier audit build, which
    // may have payment_deletes but no batch tables, upgrades cleanly.
    if (oldVersion < 68) {
      await _runMigrationStep(db, 68, 'add_mrp_to_product_metadata',
          () => db.execute('ALTER TABLE product_metadata ADD COLUMN mrp REAL'));
      await _upgradeTo64(db);
      await _runMigrationStep(db, 68, 'payment_deletes_table', () async {
        await db.execute(_paymentDeletesTableSql);
      });
      // Totals stored by an upstream v67 build used the pre-H3 discount
      // rule; recompute every total with the fixed calculator.
      await _runMigrationStep(db, 68, 'recalculate_invoice_totals',
          () => InvoiceTotalService.store(db));
      await _runMigrationStep(db, 68, 'unique_invoice_number', () async {
        // Returns false for synthetic fixtures whose invoices table lacks
        // the columns (see _renumberDuplicateInvoiceNumbers); the index
        // is then skipped too — creating it would throw the same way.
        if (await _renumberDuplicateInvoiceNumbers(db)) {
          await db.execute(
            'CREATE UNIQUE INDEX idx_inv_type_num_unique '
            'ON invoices(type, invoice_number)',
          );
        }
      });
    }
  }

  /// v67 body: every total is calculated again, not only missing ones — an
  /// older app version may have edited invoices without updating it.
  Future<void> _upgradeTo67(Database db) async {
    await _runMigrationStep(db, 67, 'add_total_amount_to_invoices',
        () => db.execute('ALTER TABLE invoices ADD COLUMN total_amount REAL'));
    await _runMigrationStep(db, 67, 'fill_invoice_total_amount',
        () => InvoiceTotalService.store(db));
    await _runMigrationStep(db, 67, 'add_invoice_type_date_index',
        () => db.execute(_invoiceDateIndexSql));
  }

  static const _invoiceDateIndexSql =
      'CREATE INDEX IF NOT EXISTS idx_inv_type_del_date ON invoices(type, deleted_at, date)';

  /// v64 body (batch-wise stock, BatchStockPlan.md P1).
  Future<void> _upgradeTo64(Database db) async {
    await _runMigrationStep(db, 64, 'create_product_batches_table', () async {
      for (final sql in _productBatchesSql) {
        await db.execute(sql);
      }
    });
    for (final (step, sql) in const [
      ('add_batch_tracking_to_products',
          'ALTER TABLE products ADD COLUMN batch_tracking INTEGER DEFAULT 1'),
      ('add_batch_id_to_invoice_items',
          'ALTER TABLE invoice_items ADD COLUMN batch_id TEXT'),
      ('add_batch_id_to_purchase_bill_items',
          'ALTER TABLE purchase_bill_items ADD COLUMN batch_id TEXT'),
      ('add_batch_number_to_purchase_bill_items',
          'ALTER TABLE purchase_bill_items ADD COLUMN batch_number TEXT'),
      ('add_manufacture_date_to_purchase_bill_items',
          'ALTER TABLE purchase_bill_items ADD COLUMN manufacture_date TEXT'),
      ('add_expiry_date_to_purchase_bill_items',
          'ALTER TABLE purchase_bill_items ADD COLUMN expiry_date TEXT'),
      ('add_mrp_to_purchase_bill_items',
          'ALTER TABLE purchase_bill_items ADD COLUMN mrp REAL'),
      ('add_sale_price_to_purchase_bill_items',
          'ALTER TABLE purchase_bill_items ADD COLUMN sale_price REAL'),
      ('add_discount_percent_to_purchase_bill_items',
          'ALTER TABLE purchase_bill_items ADD COLUMN discount_percent REAL DEFAULT 0'),
      ('add_batch_id_to_stock_transactions',
          'ALTER TABLE stock_transactions ADD COLUMN batch_id TEXT'),
    ]) {
      await _runMigrationStep(db, 64, step, () => db.execute(sql));
    }
  }

  /// M4: renumbers the later rows of each (type, invoice_number) duplicate
  /// group to MAX+1 for their type, so the unique index below can be
  /// created. The earliest row (by invoice date, then id) keeps its number;
  /// each renumber is logged to _migration_log. NULL invoice numbers are
  /// untouched — SQLite treats NULLs as distinct in a unique index, so
  /// legacy rows with no number are unaffected. Returns true when the
  /// invoices table has the columns the unique index needs; false when the
  /// step must be skipped entirely (synthetic fixtures only — see guard).
  Future<bool> _renumberDuplicateInvoiceNumbers(Database db) async {
    // Guard: minimal test fixtures may not have an invoices table, or may
    // have one without the columns this step needs (e.g. the v52 fixture's
    // `invoices (id TEXT PRIMARY KEY)`). A real database always has type +
    // invoice_number by v64 (v23 adds invoice_number), so skipping here
    // only ever affects synthetic fixtures — never a live upgrade.
    final columns = (await db.rawQuery('PRAGMA table_info(invoices)'))
        .map((row) => row['name'] as String?)
        .whereType<String>()
        .toSet();
    if (!columns.containsAll(['id', 'type', 'invoice_number'])) {
      AppLogger.d(_tag,
          'Migration v64/renumber: invoices lacks id/type/invoice_number, skipping');
      return false;
    }
    // Keep the earliest row per duplicate group (by invoice date, then id).
    final orderBy =
        columns.contains('date') ? 'date ASC, id ASC' : 'id ASC';

    int parseNum(Object? value) {
      if (value == null) return 0;
      return int.tryParse(value.toString().replaceAll(RegExp(r'\D'), '')) ?? 0;
    }

    // Running MAX per type, computed before any renumber so a new number
    // can never collide with an existing one.
    final nextByType = <String, int>{};
    final allNumbers = await db.rawQuery(
      'SELECT type, invoice_number FROM invoices '
      'WHERE invoice_number IS NOT NULL',
    );
    for (final row in allNumbers) {
      final type = row['type'] as String? ?? '';
      final n = parseNum(row['invoice_number']);
      if (n > (nextByType[type] ?? 0)) nextByType[type] = n;
    }

    final dupGroups = await db.rawQuery(
      'SELECT type, invoice_number, COUNT(*) c FROM invoices '
      'WHERE invoice_number IS NOT NULL '
      'GROUP BY type, invoice_number HAVING c > 1',
    );
    for (final group in dupGroups) {
      final type = group['type'] as String;
      final number = group['invoice_number'] as String;
      final rows = await db.query(
        'invoices',
        columns: ['id'],
        where: 'type = ? AND invoice_number = ?',
        whereArgs: [type, number],
        orderBy: orderBy,
      );
      for (final row in rows.skip(1)) {
        final next = (nextByType[type] ?? 0) + 1;
        nextByType[type] = next;
        final newNumber = next.toString().padLeft(8, '0');
        await db.update(
          'invoices',
          {'invoice_number': newNumber},
          where: 'id = ?',
          whereArgs: [row['id']],
        );
        await db.insert('_migration_log', {
          'version': 64,
          'step': 'renumber_duplicate_invoice_number',
          'status': 'success',
          'message': 'Invoice ${row['id']} ($type): $number -> $newNumber',
          'applied_at': DateTime.now().toIso8601String(),
        });
        AppLogger.d(
            _tag, 'Migration v64/renumber: ${row['id']} $number -> $newNumber');
      }
    }
    return true;
  }

  /// v62 body (purchase GST reports, PurchaseGstReportsPlan.md P0).
  Future<void> _upgradeTo62(Database db) async {
    for (final (step, sql) in const [
      ('add_supplier_gstin_to_purchase_bills',
          "ALTER TABLE purchase_bills ADD COLUMN supplier_gstin TEXT DEFAULT ''"),
      ('add_due_date_to_purchase_bills',
          'ALTER TABLE purchase_bills ADD COLUMN due_date TEXT'),
      ('add_reverse_charge_to_purchase_bills',
          'ALTER TABLE purchase_bills ADD COLUMN reverse_charge INTEGER DEFAULT 0'),
    ]) {
      await _runMigrationStep(db, 62, step, () => db.execute(sql));
    }
    // Copy each bill's supplier GSTIN once, so later supplier edits don't
    // change past periods. (Guard: minimal test fixtures lack these tables.)
    final tables = (await db.rawQuery(
            "SELECT name FROM sqlite_master WHERE type = 'table' AND name IN ('purchase_bills', 'suppliers')"))
        .length;
    if (tables == 2) {
      await _runMigrationStep(db, 62, 'backfill_purchase_bill_supplier_gstin', () async {
        await db.execute('''
          UPDATE purchase_bills SET supplier_gstin = COALESCE(
            (SELECT TRIM(s.gstin) FROM suppliers s WHERE s.id = purchase_bills.supplier_id), '')
          WHERE supplier_id IS NOT NULL AND COALESCE(supplier_gstin, '') = ''
        ''');
      });
    }
  }

  // L9 (v65): audit rows for deleted payments — written by
  // PaymentService.deletePayment in the same transaction as the delete.
  static const _paymentDeletesTableSql = '''
      CREATE TABLE payment_deletes (
        id                 TEXT PRIMARY KEY,
        payment_id         TEXT NOT NULL,
        invoice_id         TEXT NOT NULL,
        amount_paid        REAL NOT NULL,
        receipt_number     TEXT,
        deleted_by_user_id TEXT,
        deleted_at         TEXT NOT NULL
      )
    ''';

  static const _invoiceAttachmentsTableSql = '''      CREATE TABLE IF NOT EXISTS invoice_attachments (
        id          TEXT PRIMARY KEY,
        invoice_id  TEXT NOT NULL,
        file_name   TEXT NOT NULL,
        is_public   INTEGER NOT NULL DEFAULT 0,
        caption     TEXT,
        sort_order  INTEGER NOT NULL DEFAULT 0,
        created_at  TEXT NOT NULL
      )
    ''';
  static const _invoiceAttachmentsIndexSql =
      'CREATE INDEX IF NOT EXISTS idx_invoice_attachments_invoice ON invoice_attachments(invoice_id)';

  // One row per product + batch number (deleted rows included, so a deleted
  // batch is revived instead of duplicated). stock is INTEGER like
  // products.stock; products.stock = SUM(stock) for batch-tracked products.
  static const _productBatchesSql = [
    '''
      CREATE TABLE IF NOT EXISTS product_batches (
        id               TEXT PRIMARY KEY,
        product_id       TEXT NOT NULL,
        batch_number     TEXT NOT NULL,
        expiry_date      TEXT,
        manufacture_date TEXT,
        mrp              REAL,
        purchase_cost    REAL,
        sale_price       REAL,
        stock            INTEGER NOT NULL DEFAULT 0,
        created_at       TEXT NOT NULL,
        updated_at       TEXT,
        deleted_at       TEXT
      )
    ''',
    'CREATE UNIQUE INDEX IF NOT EXISTS idx_batches_product_number ON product_batches(product_id, batch_number COLLATE NOCASE)',
    'CREATE INDEX IF NOT EXISTS idx_batches_expiry ON product_batches(expiry_date)',
  ];

  // v48 performance indexes (Issues.md #37); re-run idempotently by v57.
  static const _performanceIndexes = [
    'CREATE INDEX IF NOT EXISTS idx_inv_type_del_id ON invoices(type, deleted_at, id)',
    'CREATE INDEX IF NOT EXISTS idx_inv_customer_id ON invoices(customer_id, type, date)',
    'CREATE INDEX IF NOT EXISTS idx_inv_type_num ON invoices(type, invoice_number)',
    'CREATE INDEX IF NOT EXISTS idx_inv_type_due ON invoices(type, due_date)',
    'CREATE INDEX IF NOT EXISTS idx_products_name_nc ON products(name COLLATE NOCASE)',
    'CREATE INDEX IF NOT EXISTS idx_customers_name_nc ON customers(name COLLATE NOCASE)',
    'CREATE INDEX IF NOT EXISTS idx_customers_email ON customers(email)',
    'CREATE INDEX IF NOT EXISTS idx_customers_phone ON customers(phone)',
  ];

  // Signed per-account deltas are computed once at write time; balances are
  // SUMs, never stored. upi_delta is the combined UPI/Bank account.
  static const _cashLedgerTableSql = '''
      CREATE TABLE cash_ledger (
        id              TEXT PRIMARY KEY,
        entry_type      TEXT NOT NULL,
        receipt_number  TEXT,
        exchange_amount REAL NOT NULL DEFAULT 0,
        service_fee     REAL NOT NULL DEFAULT 0,
        fee_method      TEXT,
        cash_delta      REAL NOT NULL DEFAULT 0,
        upi_delta       REAL NOT NULL DEFAULT 0,
        customer_id     TEXT,
        customer_name   TEXT,
        customer_phone  TEXT,
        date_time       TEXT NOT NULL,
        notes           TEXT,
        created_by      TEXT,
        created_at      TEXT
      )
    ''';

  // Old versions of edited / deleted cash_ledger rows (old_data = the row's
  // JSON). The current version is the cash_ledger row itself.
  static const _cashLedgerHistoryTableSql = '''
      CREATE TABLE cash_ledger_history (
        id              TEXT PRIMARY KEY,
        entry_id        TEXT NOT NULL,
        action          TEXT NOT NULL,
        old_data        TEXT NOT NULL,
        changed_by      TEXT,
        changed_by_name TEXT,
        changed_at      TEXT NOT NULL
      )
    ''';

  Future<void> _runMigrationStep(
    Database db,
    int version,
    String step,
    Future<void> Function() action,
  ) async {
    try {
      await action();
      await db.insert('_migration_log', {
        'version': version,
        'step': step,
        'status': 'success',
        'message': null,
        'applied_at': DateTime.now().toIso8601String(),
      });
      AppLogger.d(_tag, 'Migration v$version/$step: success');
    } catch (e, stack) {
      // Treat already-applied schema changes as success so a partial prior run
      // doesn't block startup (e.g. column added but version not yet bumped).
      final msg = e.toString().toLowerCase();
      if (msg.contains('duplicate column name') ||
          msg.contains('already exists')) {
        AppLogger.d(_tag, 'Migration v$version/$step: already applied, skipping');
        await db.insert('_migration_log', {
          'version': version,
          'step': step,
          'status': 'skipped',
          'message': e.toString(),
          'applied_at': DateTime.now().toIso8601String(),
        });
        return;
      }
      AppLogger.e(_tag, 'Migration v$version/$step failed', e, stack);
      await db.insert('_migration_log', {
        'version': version,
        'step': step,
        'status': 'failure',
        'message': e.toString(),
        'applied_at': DateTime.now().toIso8601String(),
      });
      rethrow;
    }
  }

  // ─────────────────────────────────────────────
  // Optional: Clear All Tables (For Debug)
  Future<void> clearAllData() async {
    final db = await database;
    await db.delete('invoice_items');
    await db.delete('invoices');
    await db.delete('customers');
    await db.delete('products');
    await db.delete('users');
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }

  /// Closes the current connection, clears the singleton reference, and
  /// re-opens a fresh connection. Call this after the DB file is replaced
  /// (e.g. after a backup restore).
  Future<Database> reinitialize() async {
    await close();
    _database = await _initDB();
    return _database!;
  }
}

/// Runs [query] once per chunk of at most 900 [ids] and concatenates the
/// rows. Keeps `IN (?,…)` under SQLite's 999 bind-variable limit on Android
/// 8–11 (Issues.md #36). [query] gets the chunk and its `?,?,…` placeholders.
Future<List<Map<String, Object?>>> queryInChunks(
  List<String> ids,
  Future<List<Map<String, Object?>>> Function(
          List<String> chunk, String placeholders)
      query,
) async {
  final rows = <Map<String, Object?>>[];
  for (var i = 0; i < ids.length; i += 900) {
    final chunk = ids.sublist(i, i + 900 > ids.length ? ids.length : i + 900);
    rows.addAll(await query(chunk, List.filled(chunk.length, '?').join(',')));
  }
  return rows;
}
