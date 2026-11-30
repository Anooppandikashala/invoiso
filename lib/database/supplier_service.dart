import 'package:invoiso/models/supplier.dart';
import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';

class SupplierService {
  static final dbHelper = DatabaseHelper();

  // ─────────────────────────────────────────────
  // CRUD for Supplier
  static Future<void> insertSupplier(Supplier supplier) async {
    final db = await dbHelper.database;
    await db.insert('suppliers', supplier.toMap());
  }

  static Future<void> updateSupplier(Supplier supplier, {DatabaseExecutor? ex}) async {
    final db = ex ?? await dbHelper.database;

    final updateMap = supplier.toMap()..remove('id');

    await db.update(
      'suppliers',
      updateMap,
      where: 'id = ?',
      whereArgs: [supplier.id],
    );
  }

  /// Phone normalisation for duplicate matching (N2). Stored phones keep
  /// their original formatting (no migration); both sides are normalised
  /// at compare time instead. Rule: strip spaces, dashes, parentheses and
  /// dots, drop a leading '+', then drop a leading '91' when what is left
  /// is 12 digits starting with '91' (the Indian country code). So
  /// '+91 98765 43210', '98765-43210' and '9876543210' are the same number.
  /// A leading trunk '0' is deliberately NOT stripped: '080 12345678'
  /// (a landline) must not collide with mobile '8012345678'. Anything
  /// else (e.g. letters in a mistyped number) is left alone, so it simply
  /// matches nothing. The SQL phone comparison in [findDuplicate] mirrors
  /// this rule with a REPLACE chain; [inFileDedupKeys] uses this directly.
  static String normalizePhone(String phone) {
    var cleaned = phone.replaceAll(RegExp(r'[ \-\(\)\.]'), '');
    if (cleaned.startsWith('+')) cleaned = cleaned.substring(1);
    if (cleaned.length == 12 && cleaned.startsWith('91')) {
      cleaned = cleaned.substring(2);
    }
    return cleaned;
  }

  /// In-file dedup keys for one CSV row (supplier CSV import). A row
  /// sharing any key with an earlier row is skipped as a duplicate.
  /// Includes the lowercased name, so name-only duplicates (same name,
  /// no contact details) are caught — as product import already does by
  /// name. Trade-off: two genuinely different suppliers sharing a name
  /// in one file are treated as one; the import preview reports the
  /// skipped row, so it stays visible instead of silent.
  static List<String> inFileDedupKeys({
    required String name,
    required String gstin,
    required String phone,
    required String email,
  }) {
    final digits = normalizePhone(phone);
    return [
      if (gstin.trim().isNotEmpty) 'g:${gstin.trim().toUpperCase()}',
      if (digits.isNotEmpty) 'p:$digits',
      if (email.trim().isNotEmpty) 'e:${email.trim().toLowerCase()}',
      if (name.trim().isNotEmpty) 'n:${name.trim().toLowerCase()}',
    ];
  }

  /// First active supplier with the same GSTIN, phone or email (CSV import
  /// match); blank values never match.
  ///
  /// Priority when the fields point at different suppliers: GSTIN, then
  /// email, then phone. GSTIN is a government-issued tax identity, so it
  /// wins; email is next; phone is last because numbers are shared and
  /// re-issued. (Previously one OR query with limit: 1 — first-match-wins
  /// in storage order, so the winner was whichever row SQLite returned.)
  ///
  /// Phone is normalised before comparing — see [normalizePhone] — so
  /// '+91 98765 43210' matches a stored '9876543210'. The SQL comparison
  /// mirrors that rule: the REPLACE chain strips the separators a stored
  /// phone may carry, and '+' survives it, so the stored value is checked
  /// against every form the number can take, with and without the
  /// country code.
  static Future<Supplier?> findDuplicate(
      String gstin, String phone, String email) async {
    final db = await dbHelper.database;
    if (gstin.trim().isNotEmpty) {
      final maps = await db.query(
        'suppliers',
        where: 'deleted_at IS NULL AND UPPER(gstin) = ?',
        whereArgs: [gstin.trim().toUpperCase()],
        limit: 1,
      );
      if (maps.isNotEmpty) return Supplier.fromMap(maps.first);
    }
    if (email.trim().isNotEmpty) {
      final maps = await db.query(
        'suppliers',
        where: 'deleted_at IS NULL AND LOWER(email) = ?',
        whereArgs: [email.trim().toLowerCase()],
        limit: 1,
      );
      if (maps.isNotEmpty) return Supplier.fromMap(maps.first);
    }
    final digits = normalizePhone(phone);
    if (digits.isNotEmpty) {
      const stored =
          "REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(phone, ' ', ''), '-', ''), '(', ''), ')', ''), '.', '')";
      final maps = await db.query(
        'suppliers',
        where: 'deleted_at IS NULL AND $stored IN (?, ?, ?, ?)',
        whereArgs: [digits, '+$digits', '91$digits', '+91$digits'],
        limit: 1,
      );
      if (maps.isNotEmpty) return Supplier.fromMap(maps.first);
    }
    return null;
  }

  static Future<void> insertBatch(List<Supplier> suppliers) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      for (final s in suppliers) {
        await txn.insert('suppliers', s.toMap());
      }
    });
  }

  /// CSV import: all rows in one transaction — fast, and a failure saves none.
  static Future<void> importBatch(
      {required List<Supplier> added, required List<Supplier> updated}) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      for (final s in added) {
        await txn.insert('suppliers', s.toMap());
      }
      for (final s in updated) {
        await updateSupplier(s, ex: txn);
      }
    });
  }

  static Future<Supplier?> getSupplierById(String id) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'suppliers',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Supplier.fromMap(maps.first);
    }
    return null;
  }

  static Future<List<Supplier>> getAllSuppliers() async {
    final db = await dbHelper.database;
    final maps = await db.query('suppliers', where: 'deleted_at IS NULL');
    return maps.map((s) => Supplier.fromMap(s)).toList();
  }

  static Future<int> getTotalSupplierCount() async {
    final db = await dbHelper.database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM suppliers WHERE deleted_at IS NULL',
    );
    int count = Sqflite.firstIntValue(result) ?? 0;
    return count;
  }

  static Future<List<Supplier>> getSuppliersPaginated({
    required int offset,
    required int limit,
    String query = '',
    String orderBy = 'name',
    bool orderASC = true,
  }) async {
    final db = await dbHelper.database;
    final order = orderASC ? "ASC" : "DESC";

    final whereParts = <String>['deleted_at IS NULL'];
    final whereArgs = <dynamic>[];
    if (query.isNotEmpty) {
      final queryLower = query.toLowerCase();
      whereParts.add(
        '(LOWER(name) LIKE ? OR LOWER(business_name) LIKE ? OR LOWER(phone) LIKE ? OR LOWER(gstin) LIKE ?)',
      );
      whereArgs.addAll(
          ['%$queryLower%', '%$queryLower%', '%$queryLower%', '%$queryLower%']);
    }

    final maps = await db.query(
      'suppliers',
      where: whereParts.join(' AND '),
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      orderBy: '$orderBy $order',
      limit: limit,
      offset: offset,
    );

    return maps.map((map) => Supplier.fromMap(map)).toList();
  }

  static Future<int> getSupplierCount([String query = '']) async {
    final db = await dbHelper.database;
    final whereParts = <String>['deleted_at IS NULL'];
    final whereArgs = <dynamic>[];
    if (query.isNotEmpty) {
      final queryLower = query.toLowerCase();
      whereParts.add(
        '(LOWER(name) LIKE ? OR LOWER(business_name) LIKE ? OR LOWER(phone) LIKE ? OR LOWER(gstin) LIKE ?)',
      );
      whereArgs.addAll(
          ['%$queryLower%', '%$queryLower%', '%$queryLower%', '%$queryLower%']);
    }
    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM suppliers WHERE ${whereParts.join(' AND ')}',
      whereArgs,
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  // ─────────────────────────────────────────────
  // Soft Delete
  static Future<void> softDeleteSupplier(String id) async {
    final db = await dbHelper.database;
    await db.update(
      'suppliers',
      {'deleted_at': DateTime.now().toIso8601String()},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<void> restoreSupplier(String id) async {
    final db = await dbHelper.database;
    await db.update(
      'suppliers',
      {'deleted_at': null},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<List<Supplier>> getDeletedSuppliers() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'suppliers',
      where: 'deleted_at IS NOT NULL',
      orderBy: 'deleted_at DESC',
    );
    return maps.map((s) => Supplier.fromMap(s)).toList();
  }

  // ─────────────────────────────────────────────
  // Live aggregate: SUM(purchase_bills.total_amount) - SUM(supplier_payments.amount_paid)
  // for this supplier's non-deleted, non-draft bills (D5 — compute, don't cache).
  static Future<double> getOutstandingBalance(String supplierId) async {
    final db = await dbHelper.database;

    final billedResult = await db.rawQuery(
      'SELECT COALESCE(SUM(total_amount), 0.0) AS total FROM purchase_bills '
      'WHERE supplier_id = ? AND deleted_at IS NULL '
      'AND COALESCE(is_draft, 0) = 0',
      [supplierId],
    );
    final billed = (billedResult.first['total'] as num).toDouble();

    final paidResult = await db.rawQuery(
      'SELECT COALESCE(SUM(sp.amount_paid), 0.0) AS paid '
      'FROM supplier_payments sp '
      'JOIN purchase_bills pb ON sp.bill_id = pb.id '
      'WHERE pb.supplier_id = ? AND pb.deleted_at IS NULL',
      [supplierId],
    );
    final paid = (paidResult.first['paid'] as num).toDouble();

    return billed - paid;
  }
}
