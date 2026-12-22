import 'package:sqflite/sqflite.dart';

import 'package:invoiso/models/product_batch.dart';
import 'database_helper.dart';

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
  static Future<void> addStock(String batchId, int delta,
      {DatabaseExecutor? ex}) async {
    if (ex == null) {
      return (await dbHelper.database)
          .transaction((txn) => addStock(batchId, delta, ex: txn));
    }
    final db = ex;
    final batch = await getById(batchId, ex: db);
    if (batch == null) return;
    await db.rawUpdate(
        'UPDATE product_batches SET stock = stock + ?, updated_at = ?, deleted_at = NULL WHERE id = ?',
        [delta, DateTime.now().toIso8601String(), batchId]);
    await syncProductTotal(batch.productId, ex: db);
  }

  /// products.stock = SUM of the product's batches. Deleted batches hold 0
  /// ([deleteBatch] refuses otherwise), so all rows are summed.
  static Future<void> syncProductTotal(String productId,
      {DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    await db.rawUpdate(
        'UPDATE products SET stock = (SELECT COALESCE(SUM(stock), 0) FROM product_batches WHERE product_id = ?) WHERE id = ?',
        [productId, productId]);
  }

  /// Soft-deletes an empty batch. Returns false (nothing changed) when the
  /// batch still holds stock.
  static Future<bool> deleteBatch(String batchId, {DatabaseExecutor? ex}) async {
    final db = await _db(ex);
    final count = await db.rawUpdate(
        'UPDATE product_batches SET deleted_at = ?, updated_at = ? WHERE id = ? AND stock = 0',
        [DateTime.now().toIso8601String(), DateTime.now().toIso8601String(), batchId]);
    return count > 0;
  }
}
