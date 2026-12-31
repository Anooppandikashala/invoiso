import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import 'package:invoiso/common/setting_key.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/models/stock_transaction.dart';
import 'database_helper.dart';
import 'package:invoiso/utils/stock_qty.dart';

/// Batch-wise stock (BatchStockPlan.md). Owns every write to
/// product_batches and keeps products.stock = SUM(batch stock) for the
/// product after each one. Pass [ex] (a Transaction) to run inside a caller's
/// transaction — opening dbHelper.database there would deadlock.
class BatchService {
  static final dbHelper = DatabaseHelper();

  static Future<DatabaseExecutor> _db(DatabaseExecutor? ex) async =>
      ex ?? await dbHelper.database;

  /// Picker / sale order: in-stock usable batches (dated, then undated),
  /// then usable with no stock, then expired; earliest expiry first; ties →
  /// oldest batch. So the first row (Enter) is never empty or expired when
  /// a better batch exists.
  static List<ProductBatch> fefoSort(List<ProductBatch> batches, DateTime today) {
    int rank(ProductBatch b) => b.isExpired(today)
        ? 3
        : b.stock <= 0
            ? 2
            : (_hasDate(b) ? 0 : 1);
    return [...batches]..sort((a, b) {
        final r = rank(a).compareTo(rank(b));
        if (r != 0) return r;
        if (_hasDate(a) && _hasDate(b)) {
          final e = DateTime.parse(a.expiryDate!).compareTo(DateTime.parse(b.expiryDate!));
          if (e != 0) return e;
        }
        return a.createdAt.compareTo(b.createdAt);
      });
  }

  static bool _hasDate(ProductBatch b) =>
      b.expiryDate != null && DateTime.tryParse(b.expiryDate!) != null;

  /// The product's batches in [fefoSort] order. Deleted ones only when asked.
  static Future<List<ProductBatch>> listForProduct(String productId,
      {bool includeDeleted = false, DateTime? today, DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final rows = await db.query('product_batches',
        where: includeDeleted
            ? 'product_id = ?'
            : 'product_id = ? AND deleted_at IS NULL',
        whereArgs: [productId]);
    return fefoSort(rows.map(ProductBatch.fromMap).toList(), today ?? DateTime.now());
  }

  static Future<ProductBatch?> getById(String id, {DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final rows = await db.query('product_batches', where: 'id = ?', whereArgs: [id]);
    return rows.isEmpty ? null : ProductBatch.fromMap(rows.first);
  }

  /// Same product + batch number, trimmed and case-insensitive, deleted
  /// rows included.
  static Future<ProductBatch?> findByNumber(String productId, String batchNumber,
      {DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final rows = await db.query('product_batches',
        where: 'product_id = ? AND batch_number = ? COLLATE NOCASE',
        whereArgs: [productId, batchNumber.trim()]);
    return rows.isEmpty ? null : ProductBatch.fromMap(rows.first);
  }

  /// Finds the batch by number (reviving a deleted one) or creates it with
  /// stock 0, then sets the details that are given. Stock is unchanged —
  /// use [addStock].
  static Future<ProductBatch> upsertByNumber({
    required String productId,
    required String batchNumber,
    String? expiryDate,
    String? manufactureDate,
    double? mrp,
    double? purchaseCost,
    double? salePrice,
    DatabaseExecutor? ex,
  }) async {
    final db = await _db(ex);
    final existing = await findByNumber(productId, batchNumber, ex: db);
    if (existing == null) {
      final batch = ProductBatch(
        productId: productId,
        batchNumber: batchNumber.trim(),
        expiryDate: expiryDate,
        manufactureDate: manufactureDate,
        mrp: mrp,
        purchaseCost: purchaseCost,
        salePrice: salePrice,
      );
      await db.insert('product_batches', batch.toMap());
      return batch;
    }
    await db.update(
      'product_batches',
      {
        if (expiryDate != null) 'expiry_date': expiryDate,
        if (manufactureDate != null) 'manufacture_date': manufactureDate,
        if (mrp != null) 'mrp': mrp,
        if (purchaseCost != null) 'purchase_cost': purchaseCost,
        if (salePrice != null) 'sale_price': salePrice,
        'updated_at': DateTime.now().toIso8601String(),
        'deleted_at': null,
      },
      where: 'id = ?',
      whereArgs: [existing.id],
    );
    return (await getById(existing.id, ex: db))!;
  }

  /// Adds [delta] (negative = take out; may go below 0, like products.stock)
  /// to the batch, revives it if deleted, and resyncs the product total.
  static Future<void> addStock(String batchId, num delta,
      {DatabaseExecutor? ex}) async {
    if (ex == null) {
      return (await dbHelper.database)
          .transaction((txn) => addStock(batchId, delta, ex: txn));
    }
    final db = ex;
    final batch = await getById(batchId, ex: db);
    if (batch == null) return;
    await db.rawUpdate(
        'UPDATE product_batches SET stock = ROUND(stock + ?, 3), updated_at = ?, deleted_at = NULL WHERE id = ?',
        [delta, DateTime.now().toIso8601String(), batchId]);
    await syncProductTotal(batch.productId, ex: db);
  }

  /// products.stock = SUM of the product's batches. Deleted batches hold 0
  /// ([deleteBatch] refuses otherwise), so all rows are summed. Also
  /// [syncProductDetails].
  static Future<void> syncProductTotal(String productId,
      {DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    await db.rawUpdate(
        'UPDATE products SET stock = (SELECT ROUND(COALESCE(SUM(stock), 0), 3) FROM product_batches WHERE product_id = ?) WHERE id = ?',
        [productId, productId]);
    await syncProductDetails(productId, ex: db);
  }

  /// The product's batch number, expiry, mfg date and MRP = those of the
  /// next batch to sell (first in [fefoSort]), blanks included. No live
  /// batch → left as they are.
  static Future<void> syncProductDetails(String productId,
      {DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final batches = await listForProduct(productId, ex: db);
    if (batches.isEmpty) return;
    final current = (await db.query('product_metadata',
            where: 'product_id = ?', whereArgs: [productId]))
        .firstOrNull;
    await _writeDetails(db, productId, batches.first, current);
  }

  /// [syncProductDetails] for every product that keeps batches, in a few
  /// queries — on load, so a batch that expired overnight hands over to
  /// the next one.
  static Future<void> syncAllProductDetails({DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final rows = await db.rawQuery('SELECT b.* FROM product_batches b '
        'JOIN products p ON p.id = b.product_id WHERE b.deleted_at IS NULL '
        "AND COALESCE(p.unlimited_stock, 0) = 0 AND COALESCE(p.batch_tracking, 1) = 1 "
        "AND COALESCE(p.type, 'product') != 'service'");
    final byProduct = <String, List<ProductBatch>>{};
    for (final r in rows) {
      final b = ProductBatch.fromMap(r);
      (byProduct[b.productId] ??= []).add(b);
    }
    final current = {
      for (final m in await db.query('product_metadata'))
        m['product_id'] as String: m,
    };
    final today = DateTime.now();
    for (final e in byProduct.entries) {
      await _writeDetails(db, e.key, fefoSort(e.value, today).first, current[e.key]);
    }
  }

  // Writes [next]'s details to the product's metadata row unless they are
  // already there ([current]: the row, null when there is none).
  static Future<void> _writeDetails(DatabaseExecutor db, String productId,
      ProductBatch next, Map<String, Object?>? current) async {
    final want = {
      'batch_number': next.batchNumber,
      'expiry_date': next.expiryDate,
      'manufacture_date': next.manufactureDate,
      'mrp': next.mrp,
    };
    if (current != null && want.keys.every((k) => current[k] == want[k])) return;
    if (current == null) {
      await db.insert('product_metadata', {'product_id': productId},
          conflictAlgorithm: ConflictAlgorithm.ignore);
    }
    await db.update('product_metadata', want,
        where: 'product_id = ?', whereArgs: [productId]);
  }

  /// Soft-deletes an empty batch. Returns false (nothing changed) when the
  /// batch still holds stock.
  static Future<bool> deleteBatch(String batchId, {DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final count = await db.rawUpdate(
        'UPDATE product_batches SET deleted_at = ?, updated_at = ? WHERE id = ? AND stock = 0',
        [DateTime.now().toIso8601String(), DateTime.now().toIso8601String(), batchId]);
    final batch = await getById(batchId, ex: db);
    if (count > 0 && batch != null) await syncProductDetails(batch.productId, ex: db);
    return count > 0;
  }

  static const openingBatchNumber = ProductBatch.openingNumber;

  /// Whether batch-wise stock is on for this company.
  static Future<bool> isModeOn({DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final rows = await db.query('settings',
        columns: ['value'], where: 'key = ?', whereArgs: [SettingKey.batchStockMode.key]);
    return rows.isNotEmpty && rows.first['value'] == 'true';
  }

  /// Mode on and the product keeps batches (not unlimited stock, not opted
  /// out). Batches are only written then — while the mode is off, stock
  /// moves on products.stock alone and [reconcileProduct] catches up later.
  static Future<bool> tracksProduct(String productId, {DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    if (!await isModeOn(ex: db)) return false;
    final rows = await db.query('products',
        columns: ['unlimited_stock', 'batch_tracking', 'type'],
        where: 'id = ?', whereArgs: [productId]);
    return rows.isNotEmpty && _keepsBatches(rows.first);
  }

  // Services, unlimited stock and opted-out products never keep batches.
  static bool _keepsBatches(Map<String, Object?> p) =>
      (p['unlimited_stock'] as int? ?? 0) == 0 &&
      (p['batch_tracking'] as int? ?? 1) == 1 &&
      (p['type'] as String? ?? 'product') != 'service';

  /// Batch a sale line takes from: its own batch if it still exists, else
  /// the first in [fefoSort] order (in stock, earliest expiry), else
  /// [defaultBatch].
  static Future<ProductBatch> pickForSale(String productId,
      {String? preferredBatchId, DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    if (preferredBatchId != null) {
      final b = await getById(preferredBatchId, ex: db);
      if (b != null && b.productId == productId) return b;
    }
    final batches = await listForProduct(productId, ex: db);
    if (batches.isNotEmpty) return batches.first;
    return defaultBatch(productId, ex: db);
  }

  /// Stock coming back (sale edited / voided) to the batch it left, else
  /// [defaultBatch] — where a pre-batch sale's stock was moved at turn-on.
  static Future<ProductBatch> pickForReturn(String productId,
      {String? batchId, DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    if (batchId != null) {
      final b = await getById(batchId, ex: db);
      if (b != null && b.productId == productId) return b;
    }
    return defaultBatch(productId, ex: db);
  }

  /// Sale stock movement (BatchStockPlan.md P4, D10): [delta] into the batch
  /// (negative = sold) and a 'sale' ledger row with the product totals.
  static Future<void> moveForSale(String batchId, num delta,
      {required String invoiceId, required DateTime date, String? notes,
      DatabaseExecutor? ex}) async {
    if (ex == null) {
      return (await dbHelper.database).transaction((txn) => moveForSale(
          batchId, delta, invoiceId: invoiceId, date: date, notes: notes, ex: txn));
    }
    await _moveLogged(batchId, delta,
        type: 'sale', referenceId: invoiceId, date: date, notes: notes, ex: ex);
  }

  // [delta] into the batch + one ledger row with the product totals.
  static Future<void> _moveLogged(String batchId, num delta,
      {required String type, String? referenceId, required DateTime date,
      String? notes, required DatabaseExecutor ex}) async {
    final batch = await getById(batchId, ex: ex);
    if (batch == null) return;
    Future<double> total() async => ((await ex.query('products',
                columns: ['stock'], where: 'id = ?', whereArgs: [batch.productId]))
            .first['stock'] as num)
        .toDouble();
    final before = await total();
    await addStock(batchId, delta, ex: ex);
    await ex.insert('stock_transactions', StockTransaction(
      id: const Uuid().v4(),
      productId: batch.productId,
      transactionType: type,
      referenceId: referenceId,
      quantityChange: delta.toDouble(),
      stockBefore: before,
      stockAfter: await total(),
      transactionDate: date,
      notes: notes,
      batchId: batchId,
    ).toMap());
  }

  /// Manual stock count of a batch (product Batches dialog, BatchStockPlan.md
  /// P6): sets it to [newQty] and logs an 'adjustment' with no reference
  /// (how StockLedgerPlan tells manual changes apart) and [reason].
  static Future<void> adjustBatch(String batchId, num newQty, {String? reason}) async {
    await (await dbHelper.database).transaction((txn) async {
      final batch = await getById(batchId, ex: txn);
      if (batch == null || batch.stock == newQty) return;
      await _moveLogged(batchId, stockQty(newQty - batch.stock),
          type: 'adjustment', date: DateTime.now(), notes: reason, ex: txn);
    });
  }

  /// Saves every detail of [batch] as given (blank clears). False when
  /// another batch of the product already has its number. Purchase lines
  /// keep the number typed on the bill (re-saving one keeps its batch_id).
  static Future<bool> updateBatch(ProductBatch batch) async {
    final number = batch.batchNumber.trim();
    if (number.isEmpty) return false;
    final db = await dbHelper.database;
    return db.transaction((txn) async {
      final same = await findByNumber(batch.productId, number, ex: txn);
      if (same != null && same.id != batch.id) return false;
      await txn.update('product_batches', {
        'batch_number': number,
        'expiry_date': batch.expiryDate,
        'manufacture_date': batch.manufactureDate,
        'mrp': batch.mrp,
        'purchase_cost': batch.purchaseCost,
        'sale_price': batch.salePrice,
        'updated_at': DateTime.now().toIso8601String(),
      }, where: 'id = ?', whereArgs: [batch.id]);
      await syncProductDetails(batch.productId, ex: txn);
      return true;
    });
  }

  /// New batch from the Batches dialog with [openingQty] (an adjustment).
  /// False when the number is taken by a live batch; a deleted one with
  /// that number comes back.
  static Future<bool> addBatch(ProductBatch batch, num openingQty) async {
    final number = batch.batchNumber.trim();
    final existing = await findByNumber(batch.productId, number);
    if (number.isEmpty || (existing != null && existing.deletedAt == null)) return false;
    await reconcileProduct(batch.productId);
    final row = await upsertByNumber(productId: batch.productId, batchNumber: number);
    await updateBatch(ProductBatch(
      id: row.id, productId: batch.productId, batchNumber: number,
      expiryDate: batch.expiryDate, manufactureDate: batch.manufactureDate,
      mrp: batch.mrp, purchaseCost: batch.purchaseCost, salePrice: batch.salePrice,
    ));
    if (openingQty != 0) {
      await adjustBatch(row.id, (await getById(row.id))!.stock + openingQty,
          reason: 'opening stock');
    }
    return true;
  }

  /// The product keeps batches (D1 per-product opt-out; read by query, not
  /// on the Product model, so product edits never reset it).
  static Future<bool> isTrackingOn(String productId) async {
    final rows = await (await dbHelper.database).query('products',
        columns: ['batch_tracking'], where: 'id = ?', whereArgs: [productId]);
    return rows.isNotEmpty && (rows.first['batch_tracking'] as int? ?? 1) == 1;
  }

  /// Opt the product in / out. Back in: stock sold meanwhile is caught up
  /// (difference to OPENING).
  static Future<void> setTracking(String productId, bool on) async {
    await (await dbHelper.database).update('products', {'batch_tracking': on ? 1 : 0},
        where: 'id = ?', whereArgs: [productId]);
    if (on && await tracksProduct(productId)) await reconcileProduct(productId);
  }

  /// Batches a sale can pick from (stock moved in first), in [fefoSort]
  /// order; null when the product isn't batch-tracked.
  static Future<List<ProductBatch>?> batchesForSale(String productId) async {
    if (!await tracksProduct(productId)) return null;
    await reconcileProduct(productId);
    return listForProduct(productId);
  }

  /// Batch for stock that has no batch of its own (a purchase line left
  /// blank, a line from before batch mode): OPENING if the product has one,
  /// else its oldest batch (where its stock was moved when the mode was
  /// turned on), else a new OPENING.
  static Future<ProductBatch> defaultBatch(String productId,
      {DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final opening = await findByNumber(productId, openingBatchNumber, ex: db);
    if (opening != null) return opening;
    final rows = await db.query('product_batches',
        where: 'product_id = ? AND deleted_at IS NULL',
        whereArgs: [productId], orderBy: 'created_at ASC', limit: 1);
    if (rows.isNotEmpty) return ProductBatch.fromMap(rows.first);
    return upsertByNumber(productId: productId, batchNumber: openingBatchNumber, ex: db);
  }

  /// Makes the product's batches hold its current stock. No batches yet →
  /// one batch from its metadata (batch number, else OPENING; expiry, mfg
  /// date, MRP) holding all of products.stock. Has batches but the total
  /// differs (stock changed outside batches) → the difference goes to the
  /// OPENING batch. Skips unlimited-stock and opted-out products. Call before
  /// a product's first batch write, so existing stock is never wiped.
  static Future<void> reconcileProduct(String productId,
      {DatabaseExecutor? ex}) async {
    // One transaction: two loads at once (dashboard + reports) must not both
    // read the same difference and add it twice.
    if (ex == null) {
      return (await dbHelper.database)
          .transaction((txn) => reconcileProduct(productId, ex: txn));
    }
    final db = ex;
    final products = await db.query('products',
        columns: ['stock', 'unlimited_stock', 'batch_tracking', 'type', 'purchase_price'],
        where: 'id = ?', whereArgs: [productId]);
    if (products.isEmpty) return;
    final p = products.first;
    if (!_keepsBatches(p)) return;
    final sums = await db.rawQuery(
        'SELECT COUNT(*) AS n, COALESCE(SUM(stock), 0) AS s FROM product_batches WHERE product_id = ?',
        [productId]);
    final count = sums.first['n'] as int;
    final diff = stockQty((p['stock'] as num? ?? 0) - (sums.first['s'] as num));

    ProductBatch? batch;
    if (count == 0) {
      final meta = (await db.query('product_metadata',
              where: 'product_id = ?', whereArgs: [productId]))
          .firstOrNull;
      final metaNumber = (meta?['batch_number'] as String? ?? '').trim();
      if (diff == 0 && metaNumber.isEmpty) return; // nothing worth a batch
      final cost = (p['purchase_price'] as num?)?.toDouble() ?? 0;
      batch = await upsertByNumber(
        productId: productId,
        batchNumber: metaNumber.isEmpty ? openingBatchNumber : metaNumber,
        expiryDate: _nonEmpty(meta?['expiry_date']),
        manufactureDate: _nonEmpty(meta?['manufacture_date']),
        mrp: (meta?['mrp'] as num?)?.toDouble(),
        purchaseCost: cost > 0 ? cost : null,
        ex: db,
      );
    } else if (diff != 0) {
      batch = await upsertByNumber(
          productId: productId, batchNumber: openingBatchNumber, ex: db);
    }
    if (batch != null && diff != 0) await addStock(batch.id, diff, ex: db);
  }

  static String? _nonEmpty(Object? v) =>
      (v is String && v.trim().isNotEmpty) ? v.trim() : null;

  /// Turns batch-wise stock on: every stocked product's current stock moves
  /// into its batches ([reconcileProduct]), in one transaction. Returns how
  /// many products are batch-tracked.
  static Future<int> enableMode() async {
    final db = await dbHelper.database;
    return db.transaction((txn) async {
      final count = await reconcileAll(ex: txn);
      await txn.insert('settings',
          {'key': SettingKey.batchStockMode.key, 'value': 'true'},
          conflictAlgorithm: ConflictAlgorithm.replace);
      return count;
    });
  }

  /// [reconcileProduct] for every product that keeps batches; how many.
  static Future<int> reconcileAll({DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final ids = (await db.query('products',
            columns: ['id'],
            where: "COALESCE(unlimited_stock, 0) = 0 AND COALESCE(batch_tracking, 1) = 1 AND COALESCE(type, 'product') != 'service'"))
        .map((r) => r['id'] as String)
        .toList();
    for (final id in ids) {
      await reconcileProduct(id, ex: ex);
    }
    return ids.length;
  }

  /// Every live batch of the products that keep batches (stock moved in
  /// first), for the Batches CSV: (product name, batch), by product name.
  static Future<List<(String, ProductBatch)>> allBatchesForExport() async {
    await reconcileAll();
    final rows = await (await dbHelper.database).rawQuery(
        'SELECT b.*, p.name AS product_name FROM product_batches b '
        'JOIN products p ON p.id = b.product_id '
        "WHERE b.deleted_at IS NULL AND COALESCE(p.unlimited_stock, 0) = 0 "
        "AND COALESCE(p.batch_tracking, 1) = 1 AND COALESCE(p.type, 'product') != 'service' "
        'ORDER BY p.name COLLATE NOCASE, b.expiry_date IS NULL, b.expiry_date, b.created_at');
    return [for (final r in rows) (r['product_name'] as String, ProductBatch.fromMap(r))];
  }

  /// Batch reports (P7): live batches holding stock (negative included) of
  /// products that keep batches; none while the mode is off. Only products
  /// whose stock differs from their batches are reconciled first, so the
  /// dashboard can call this on every load. By product name, then expiry.
  static Future<List<BatchStockRow>> batchStockRows() async {
    final db = await dbHelper.database;
    if (!await isModeOn(ex: db)) return const [];
    const keeps = "COALESCE(p.unlimited_stock, 0) = 0 AND COALESCE(p.batch_tracking, 1) = 1 "
        "AND COALESCE(p.type, 'product') != 'service'";
    final stale = await db.rawQuery('SELECT p.id FROM products p WHERE $keeps AND '
        'COALESCE(p.stock, 0) != (SELECT ROUND(COALESCE(SUM(b.stock), 0), 3) FROM product_batches b '
        'WHERE b.product_id = p.id)');
    for (final r in stale) {
      await reconcileProduct(r['id'] as String);
    }
    await syncAllProductDetails(ex: db);
    final rows = await db.rawQuery(
        'SELECT b.*, p.name AS product_name, p.unit AS product_unit, '
        'p.purchase_price AS product_cost FROM product_batches b '
        'JOIN products p ON p.id = b.product_id '
        'WHERE b.deleted_at IS NULL AND b.stock != 0 AND $keeps '
        'ORDER BY p.name COLLATE NOCASE, p.id, b.expiry_date IS NULL, b.expiry_date, b.created_at');
    return [
      for (final r in rows)
        BatchStockRow(
          batch: ProductBatch.fromMap(r),
          productName: r['product_name'] as String? ?? '',
          unit: r['product_unit'] as String? ?? '',
          unitCost: (r['purchase_cost'] as num?)?.toDouble() ??
              (r['product_cost'] as num?)?.toDouble() ??
              0,
        ),
    ];
  }

  /// Near expiry: in-stock dated batches expiring by [today] + [days]
  /// (already expired included — see [ProductBatch.isExpired]), earliest
  /// expiry first.
  static List<BatchStockRow> expiringWithin(
      List<BatchStockRow> rows, int days, DateTime today) {
    final limit = DateTime(today.year, today.month, today.day + days);
    bool within(String? iso) {
      final d = DateTime.tryParse(iso ?? '');
      return d != null && !DateTime(d.year, d.month, d.day).isAfter(limit);
    }
    // Earliest expiry first (expired on top), then product name.
    return [for (final r in rows) if (r.batch.stock > 0 && within(r.batch.expiryDate)) r]
      ..sort((a, b) {
        final c = a.batch.expiryDate!.compareTo(b.batch.expiryDate!);
        return c != 0 ? c : a.productName.toLowerCase().compareTo(b.productName.toLowerCase());
      });
  }

  /// Turns batch-wise stock off. Batches and history are kept;
  /// products.stock already holds the total.
  static Future<void> disableMode() async {
    final db = await dbHelper.database;
    await db.insert('settings',
        {'key': SettingKey.batchStockMode.key, 'value': 'false'},
        conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
