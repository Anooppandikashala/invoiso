import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/models/product.dart';
import 'package:sqflite/sqflite.dart';
import 'package:invoiso/models/product_list_stats.dart';
import 'database_helper.dart';

class ProductService {
  static final dbHelper = DatabaseHelper();

  // ─────────────────────────────────────────────
  // CRUD for Product
  static Future<void> insertProduct(Product product) async {
    final db = await dbHelper.database;
    await db.insert(
      'products',
      product.toMap(),
    );
  }

  static Future<List<Product>> getAllProducts() async {
    final db = await dbHelper.database;
    final maps = await db.query('products');

    if (maps.isEmpty) return [];
    return maps.map((p) => Product.fromMap(p)).toList();
  }

  static Future<int> getTotalProductCount() async {
    final db = await dbHelper.database; // your initialized Database object
    final result = await db.rawQuery('SELECT COUNT(*) FROM products');
    int count = Sqflite.firstIntValue(result) ?? 0;
    return count;
  }

  static Future<List<Product>> getOutOfStockProducts() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'products',
      where: 'stock <= ? AND unlimited_stock = 0',
      whereArgs: [0],
      orderBy: 'name COLLATE NOCASE ASC',
    );

    return maps.map((p) => Product.fromMap(p)).toList();
  }

  /// In stock but at or below the product's own low-stock limit (default 10).
  static Future<List<Product>> getLowStockProducts() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'products',
      where: _lowStockWhere,
      orderBy: 'name COLLATE NOCASE ASC',
    );
    return maps.map((p) => Product.fromMap(p)).toList();
  }

  static Future<Product?> getProductById(String id, {DatabaseExecutor? ex}) async {
    final db = ex ?? await dbHelper.database;
    final maps = await db.query(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Product.fromMap(maps.first);
    }
    return null;
  }

  static Future<void> updateProduct(Product product, {DatabaseExecutor? ex}) async {
    final db = ex ?? await dbHelper.database;

    // Create a map without the 'id' field
    final updateMap = product.toMap();
    updateMap.remove('id');
    // Batch-wise stock: a batch-tracked product's stock is its batches' sum —
    // an edit or CSV overwrite (maybe from a stale copy) never writes it.
    if (await BatchService.tracksProduct(product.id, ex: db)) updateMap.remove('stock');

    await db.update(
      'products',
      updateMap,
      where: 'id = ?',
      whereArgs: [product.id],
    );
    // Unlimited → limited again: stock is what its batches still hold.
    if (await BatchService.tracksProduct(product.id, ex: db) &&
        (await BatchService.listForProduct(product.id, ex: db)).isNotEmpty) {
      await BatchService.syncProductTotal(product.id, ex: db);
    }
  }

  static Future<List<Product>> searchProducts(String query, {String? type}) async {
    final db = await dbHelper.database;
    final typeFilter = (type != null && type != 'both') ? type : null;
    if (query.isEmpty) {
      final result = await db.query(
        'products',
        where: typeFilter != null ? 'type = ?' : null,
        whereArgs: typeFilter != null ? [typeFilter] : null,
      );
      return result.map((e) => Product.fromMap(e)).toList();
    } else {
      final queryLOwer = query.toLowerCase();
      final result = await db.query(
        'products',
        where: typeFilter != null
            ? '(LOWER(name) LIKE ? OR LOWER(hsncode) LIKE ?) AND type = ?'
            : 'LOWER(name) LIKE ? OR LOWER(hsncode) LIKE ?',
        whereArgs: typeFilter != null
            ? ['%$queryLOwer%', '%$queryLOwer%', typeFilter]
            : ['%$queryLOwer%', '%$queryLOwer%'],
      );
      return result.map((e) => Product.fromMap(e)).toList();
    }
  }

  static Future<List<Product>> getProductsPaginated({
    required int offset,
    required int limit,
    String query = '',
    String orderBy = 'name',
    bool orderASC = true,
    String? type,
  }) async {
    final db = await dbHelper.database;
    final order = orderASC ? "ASC" : "DESC";
    final typeFilter = (type != null && type != 'both') ? type : null;

    final (where, whereArgs) = _pickerWhere(query, typeFilter);

    final maps = await db.query(
      'products',
      where: where,
      whereArgs: whereArgs,
      orderBy: '$orderBy COLLATE NOCASE $order',
      limit: limit,
      offset: offset,
    );

    return maps.map((map) => Product.fromMap(map)).toList();
  }

  static Future<int> getProductCount([String query = '', String? type]) async {
    final db = await dbHelper.database;
    final typeFilter = (type != null && type != 'both') ? type : null;
    final (where, whereArgs) = _pickerWhere(query, typeFilter);
    return Sqflite.firstIntValue(await db.rawQuery(
      "SELECT COUNT(*) FROM products${where == null ? '' : ' WHERE $where'}",
      whereArgs,
    ))!;
  }

  /// Picker search (invoice / purchase bill item search): name, alias,
  /// description, HSN, or SKU (product_metadata) — one SQL query, no
  /// metadata loaded into memory.
  static (String?, List<Object?>) _pickerWhere(String query, String? typeFilter) {
    final parts = <String>[];
    final args = <Object?>[];
    if (query.trim().isNotEmpty) {
      final escaped = query
          .trim()
          .toLowerCase()
          .replaceAll(r'\', r'\\')
          .replaceAll('%', r'\%')
          .replaceAll('_', r'\_');
      final q = '%$escaped%';
      parts.add(r"(LOWER(name) LIKE ? ESCAPE '\' OR LOWER(alias_name) LIKE ? ESCAPE '\' "
          r"OR LOWER(description) LIKE ? ESCAPE '\' OR LOWER(hsncode) LIKE ? ESCAPE '\' "
          r"OR id IN (SELECT product_id FROM product_metadata WHERE LOWER(sku_code) LIKE ? ESCAPE '\'))");
      args.addAll([q, q, q, q, q]);
    }
    if (typeFilter != null) {
      parts.add('$_typeExpr = ?');
      args.add(typeFilter);
    }
    return (parts.isEmpty ? null : parts.join(' AND '), args);
  }

  // ─────────────────────────────────────────────
  // Product management list (Issues.md #42) — one page + counts in SQL,
  // instead of loading the whole catalog into memory. COALESCE defaults
  // mirror Product.fromMap so SQL and Dart agree on NULL legacy rows.

  static const _typeExpr = "COALESCE(type, 'product')";
  static const _trackedExpr = 'COALESCE(unlimited_stock, 0) = 0';
  static const _stockExpr = 'COALESCE(stock, 0)';
  static const _lowStockWhere = '$_trackedExpr AND $_stockExpr > 0 '
      'AND $_stockExpr <= COALESCE(low_stock_limit, 10)';
  // Only ISO-looking dates count (DateTime.tryParse fails on others).
  static const _expiredIdsSql = 'SELECT product_id FROM product_metadata '
      "WHERE expiry_date GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]*' "
      'AND expiry_date < ?';

  /// [tab]: 'all' | 'product' | 'service' | 'low' | 'out' | 'expired'.
  static (String?, List<Object?>) _productListWhere(String query, String tab) {
    final parts = <String>[];
    final args = <Object?>[];
    if (query.trim().isNotEmpty) {
      final q = query
          .trim()
          .replaceAll(r'\', r'\\')
          .replaceAll('%', r'\%')
          .replaceAll('_', r'\_');
      parts.add(r"(name LIKE ? ESCAPE '\' OR alias_name LIKE ? ESCAPE '\' "
          r"OR hsncode LIKE ? ESCAPE '\' OR id IN (SELECT product_id FROM "
          r"product_metadata WHERE sku_code LIKE ? ESCAPE '\'))");
      args.addAll(['%$q%', '%$q%', '%$q%', '%$q%']);
    }
    switch (tab) {
      case 'product':
      case 'service':
        parts.add('$_typeExpr = ?');
        args.add(tab);
      case 'low':
        parts.add(_lowStockWhere);
      case 'out':
        parts.add('$_trackedExpr AND $_stockExpr <= 0');
      case 'expired':
        parts.add('id IN ($_expiredIdsSql)');
        args.add(DateTime.now().toIso8601String());
    }
    return (parts.isEmpty ? null : parts.join(' AND '), args);
  }

  static Future<List<Product>> getProductListPage({
    required int offset,
    required int limit,
    String query = '',
    String tab = 'all',
    String orderBy = 'name', // 'name' | 'price' | 'stock' | 'id'
    bool ascending = true,
  }) async {
    final db = await dbHelper.database;
    final (where, args) = _productListWhere(query, tab);
    final dir = ascending ? 'ASC' : 'DESC';
    final order = switch (orderBy) {
      'price' => 'COALESCE(price, 0) $dir',
      'stock' => '$_stockExpr $dir',
      // ids are random UUIDs → "ID oldest/newest" = insert order (rowid).
      'id' => 'rowid $dir',
      _ => 'name COLLATE NOCASE $dir',
    };
    final maps = await db.query(
      'products',
      where: where,
      whereArgs: args,
      orderBy: '$order, id ASC', // id tie-break keeps pages stable
      limit: limit,
      offset: offset,
    );
    return maps.map((m) => Product.fromMap(m)).toList();
  }

  static Future<int> getProductListCount(
      {String query = '', String tab = 'all'}) async {
    final db = await dbHelper.database;
    final (where, args) = _productListWhere(query, tab);
    final rows = await db.rawQuery(
      'SELECT COUNT(*) FROM products${where == null ? '' : ' WHERE $where'}',
      args,
    );
    return Sqflite.firstIntValue(rows) ?? 0;
  }

  static Future<ProductListStats> getProductListStats() async {
    final db = await dbHelper.database;
    final r = (await db.rawQuery(
      'SELECT COUNT(*) AS all_count, '
      "COALESCE(SUM($_typeExpr = 'product'), 0) AS products, "
      "COALESCE(SUM($_typeExpr = 'service'), 0) AS services, "
      'COALESCE(SUM($_lowStockWhere), 0) AS low_stock, '
      'COALESCE(SUM($_trackedExpr AND $_stockExpr <= 0), 0) AS out_of_stock, '
      'COALESCE(SUM(id IN ($_expiredIdsSql)), 0) AS expired '
      'FROM products',
      [DateTime.now().toIso8601String()],
    ))
        .first;
    int v(String k) => (r[k] as num?)?.toInt() ?? 0;
    return (
      all: v('all_count'),
      products: v('products'),
      services: v('services'),
      lowStock: v('low_stock'),
      outOfStock: v('out_of_stock'),
      expired: v('expired'),
    );
  }

  static Future<void> deleteProduct(String id) async {
    final db = await dbHelper.database;
    await db.delete('products', where: 'id = ?', whereArgs: [id]);
    await db.delete('product_metadata', where: 'product_id = ?', whereArgs: [id]);
    // Batch-wise stock: its batches go with it (lines keep their printed
    // batch details; batch_id just no longer resolves).
    await db.delete('product_batches', where: 'product_id = ?', whereArgs: [id]);
  }

  // ─────────────────────────────────────────────
  // CRUD for ProductMetadata
  static Future<ProductMetadata?> getProductMetadata(String productId) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'product_metadata',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
    return maps.isNotEmpty ? ProductMetadata.fromMap(maps.first) : null;
  }

  static Future<Map<String, ProductMetadata>> getAllProductMetadata() async {
    final db = await dbHelper.database;
    final maps = await db.query('product_metadata');
    return {
      for (final m in maps) m['product_id'] as String: ProductMetadata.fromMap(m)
    };
  }

  static Future<Map<String, ProductMetadata>> getProductMetadataForIds(
      List<String> productIds) async {
    if (productIds.isEmpty) return {};
    final db = await dbHelper.database;
    final maps = await queryInChunks(
      productIds,
      (chunk, placeholders) => db.query(
        'product_metadata',
        where: 'product_id IN ($placeholders)',
        whereArgs: chunk,
      ),
    );
    return {
      for (final m in maps) m['product_id'] as String: ProductMetadata.fromMap(m)
    };
  }

  static Future<void> upsertProductMetadata(ProductMetadata metadata,
      {DatabaseExecutor? ex}) async {
    final db = ex ?? await dbHelper.database;
    if (metadata.isEmpty) {
      await deleteProductMetadata(metadata.productId, ex: db);
      return;
    }
    await db.insert(
      'product_metadata',
      metadata.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    // Batch-wise stock: batch / dates / MRP stay those of the next batch to sell.
    if (await BatchService.tracksProduct(metadata.productId, ex: db)) {
      await BatchService.syncProductDetails(metadata.productId, ex: db);
    }
  }

  static Future<void> deleteProductMetadata(String productId, {DatabaseExecutor? ex}) async {
    final db = ex ?? await dbHelper.database;
    await db.delete('product_metadata', where: 'product_id = ?', whereArgs: [productId]);
  }

  static Future<void> updateProductStock(String id, int newStock,
      {DatabaseExecutor? ex}) async {
    final db = ex ?? await dbHelper.database;
    // Batch-wise stock: the change lands in the product's batches.
    if (await BatchService.tracksProduct(id, ex: ex)) {
      await db.update('products', {'stock': newStock}, where: 'id = ?', whereArgs: [id]);
      await BatchService.reconcileProduct(id, ex: ex);
      return;
    }
    await db.update('products', {'stock': newStock},
        where: 'id = ?', whereArgs: [id]);
  }

  // M5 — txn-aware stock helpers. Inside a `db.transaction` callback the
  // [Transaction] object must be used: the shared Database handle from
  // [dbHelper] would deadlock, which is why stock used to be deducted
  // outside the transaction (and could then half-apply). These two are the
  // only stock access the invoice transaction uses.
  static Future<Product?> getProductByIdTxn(Transaction txn, String id) async {
    final maps = await txn.query(
      'products',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return maps.isNotEmpty ? Product.fromMap(maps.first) : null;
  }

  static Future<void> updateProductStockTxn(
      Transaction txn, String id, int newStock) async {
    await txn.update('products', {'stock': newStock},
        where: 'id = ?', whereArgs: [id]);
  }

  static Future<void> updatePurchaseInfo(
    String id, {
    required double? purchasePrice, // null: keep the current price
    required DateTime lastPurchaseDate,
    DatabaseExecutor? ex,
  }) async {
    final db = ex ?? await dbHelper.database;
    await db.update(
      'products',
      {
        if (purchasePrice != null) 'purchase_price': purchasePrice,
        'last_purchase_date': lastPurchaseDate.toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<bool> hasSufficientStock(String productId, int quantity) async {
    final product = await getProductById(productId);
    if (product == null) return false;
    return product.unlimitedStock || product.stock >= quantity;
  }

  /// Find an existing product by name (case-insensitive).
  static Future<Product?> findDuplicateByName(String name) async {
    if (name.trim().isEmpty) return null;
    final db = await dbHelper.database;
    final maps = await db.query(
      'products',
      where: 'name = ? COLLATE NOCASE', // indexed
      whereArgs: [name.trim()],
      limit: 1,
    );
    return maps.isNotEmpty ? Product.fromMap(maps.first) : null;
  }

  /// Products already using any of [skus] (case-insensitive) — only the
  /// matching rows, for the duplicate-SKU warning.
  static Future<List<({String id, String name, String sku})>> findProductsBySku(
      List<String> skus) async {
    final keys = skus
        .map((s) => s.trim().toLowerCase())
        .where((s) => s.isNotEmpty)
        .toSet()
        .toList();
    if (keys.isEmpty) return [];
    final db = await dbHelper.database;
    final rows = await queryInChunks(
      keys,
      (chunk, placeholders) => db.rawQuery(
        'SELECT p.id, p.name, m.sku_code FROM product_metadata m '
        'JOIN products p ON p.id = m.product_id '
        'WHERE LOWER(TRIM(m.sku_code)) IN ($placeholders)',
        chunk,
      ),
    );
    return [
      for (final r in rows)
        (id: r['id'] as String, name: r['name'] as String? ?? '', sku: r['sku_code'] as String)
    ];
  }

  static Future<void> deleteAllProducts() async {
    final db = await dbHelper.database;
    await db.delete('products');
    await db.delete('product_batches');
  }

  /// Insert products in batches of [batchSize] rows per transaction.
  static Future<void> insertBatch(List<Product> products,
      {int batchSize = 50}) async {
    final db = await dbHelper.database;
    for (int i = 0; i < products.length; i += batchSize) {
      final chunk =
          products.sublist(i, (i + batchSize).clamp(0, products.length));
      await db.transaction((txn) async {
        for (final p in chunk) {
          await txn.insert('products', p.toMap());
        }
      });
    }
  }

  /// CSV import: all rows in one transaction — fast, and a failure saves none.
  static Future<void> importBatch({
    required List<Product> added,
    required List<Product> updated,
    required List<ProductMetadata> metadata,
  }) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      for (final p in added) {
        await txn.insert('products', p.toMap());
      }
      for (final p in updated) {
        await updateProduct(p, ex: txn);
      }
      for (final m in metadata) {
        await upsertProductMetadata(m, ex: txn);
      }
    });
  }
}
