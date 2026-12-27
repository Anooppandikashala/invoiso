import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/domain/invoice_calculator.dart';
import 'package:invoiso/utils/app_date.dart';
import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/models/purchase_bill_item.dart';
import 'package:invoiso/models/stock_transaction.dart';
import 'package:invoiso/models/supplier_payment.dart';
import 'database_helper.dart';

class PurchaseBillService {
  static final dbHelper = DatabaseHelper();

  // ─────────────────────────────────────────────
  // Insert Purchase Bill + Items + Stock Addition (transactional)
  static Future<void> insertPurchaseBill(PurchaseBill bill) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      await txn.insert('purchase_bills', {
        'id': bill.id,
        'supplier_id': bill.supplierId,
        'supplier_name': bill.supplierName,
        'bill_number': bill.billNumber,
        'bill_date': bill.billDate.toIso8601String(),
        'notes': bill.notes,
        'attachment_path': bill.attachmentPath,
        'subtotal': bill.subtotal,
        'tax_amount': bill.tax,
        'total_amount': bill.total,
        'created_at': DateTime.now().toIso8601String(),
        'is_draft': bill.isDraft ? 1 : 0,
        'supplier_gstin': bill.supplierGstin,
        'due_date': bill.dueDate?.toIso8601String(),
        'reverse_charge': bill.reverseCharge ? 1 : 0,
      });

      for (var item in bill.items) {
        await txn.insert('purchase_bill_items', {
          'bill_id': bill.id,
          ...item.toMap(),
        });
      }

      // Stock, purchase info and ledger in the same transaction: saved together
      // or not at all. Drafts are inert.
      if (bill.isDraft) return;
      for (var item in bill.items) {
        await _applyPurchase(txn, item, bill);
      }
      await _refreshPurchaseInfo(txn, _productIds(bill.items));
      await _applyLatestBatchDetails(txn, bill);
    });
  }

  static Future<void> updatePurchaseBill(PurchaseBill bill) async {
    final db = await dbHelper.database;

    // Fetch existing items before the transaction (to reverse their stock)
    final oldItems = await db.query(
      'purchase_bill_items',
      where: 'bill_id = ?',
      whereArgs: [bill.id],
    );
    final oldRow = await db.query('purchase_bills',
        columns: ['is_draft'], where: 'id = ?', whereArgs: [bill.id]);
    final wasDraft =
        oldRow.isNotEmpty && (oldRow.first['is_draft'] as int? ?? 0) == 1;
    // One-way: a final bill's stock is already applied and may have payments.
    if (!wasDraft && bill.isDraft) {
      throw StateError('A final purchase bill cannot be saved as a draft.');
    }

    await db.transaction((txn) async {
      await txn.update(
        'purchase_bills',
        {
          'supplier_id': bill.supplierId,
          'supplier_name': bill.supplierName,
          'bill_number': bill.billNumber,
          'bill_date': bill.billDate.toIso8601String(),
          'notes': bill.notes,
          'attachment_path': bill.attachmentPath,
          'subtotal': bill.subtotal,
          'tax_amount': bill.tax,
          'total_amount': bill.total,
          'is_draft': bill.isDraft ? 1 : 0,
          'supplier_gstin': bill.supplierGstin,
          'due_date': bill.dueDate?.toIso8601String(),
          'reverse_charge': bill.reverseCharge ? 1 : 0,
        },
        where: 'id = ?',
        whereArgs: [bill.id],
      );

      await txn.delete(
        'purchase_bill_items',
        where: 'bill_id = ?',
        whereArgs: [bill.id],
      );

      for (var item in bill.items) {
        await txn.insert('purchase_bill_items', {
          'bill_id': bill.id,
          ...item.toMap(),
        });
      }

      // Reverse stock for old items, then reapply for new items. Each step
      // writes its own stock_transactions row rather than mutating the original
      // purchase row — same append-only ledger philosophy as the soft-delete
      // compensating reversal (D6).
      for (var oldItem in wasDraft ? const <Map<String, Object?>>[] : oldItems) {
        final rawQty = oldItem['quantity'];
        final qty = rawQty is int ? rawQty.toDouble() : (rawQty as num).toDouble();
        await _reverseStock(
          txn,
          productId: oldItem['product_id'] as String?,
          quantity: qty,
          referenceDate: bill.billDate,
          billId: bill.id,
          notes: 'bill update reversal',
          batchId: oldItem['batch_id'] as String?,
        );
      }
      if (!bill.isDraft) {
        final saved = {
          if (!wasDraft) for (final r in oldItems) r['id'] as String: r,
        };
        for (var item in bill.items) {
          await _applyPurchase(txn, item, bill, saved: saved[item.id]);
        }
      }
      await _refreshPurchaseInfo(txn, {
        ...oldItems.map((r) => r['product_id'] as String?).whereType<String>(),
        ..._productIds(bill.items),
      });
      // A draft being finalised had no effect yet → all its lines count as new.
      await _applyLatestBatchDetails(txn, bill,
          oldRows: wasDraft ? const {} : {for (final r in oldItems) r['id'] as String: r});
    });
  }

  // ─────────────────────────────────────────────
  // Apply one purchased line item: stock addition + ledger row. Ad-hoc items
  // (product_id == null) and unlimited-stock products are skipped. Purchase
  // price / last purchase date are synced separately by _refreshPurchaseInfo.
  // [saved]: the line as it was saved (edit / restore). Its batch is kept
  // while the typed number is unchanged — even if renamed in Batches — and
  // only details changed on the bill are written, so corrections made in
  // the product's Batches dialog survive a re-save or restore.
  static Future<void> _applyPurchase(
      DatabaseExecutor txn, PurchaseBillItem item, PurchaseBill bill,
      {String? notes, Map<String, Object?>? saved}) async {
    if (item.productId == null) return;
    final product = await ProductService.getProductById(item.productId!, ex: txn);
    if (product == null || product.unlimitedStock) return;

    // D2: products.stock stays INTEGER (rounds), while purchase_bill_items
    // .quantity / stock_transactions.quantity_change stay REAL so the audit
    // trail keeps full precision even though the stock counter rounds.
    final stockBefore = product.stock;
    String? batchId;
    int stockAfter;
    if (await BatchService.tracksProduct(product.id, ex: txn)) {
      // Batch-wise stock: into the typed batch (blank → OPENING), after the
      // product's current stock is in its batches (never wiped).
      await BatchService.reconcileProduct(product.id, ex: txn);
      final number = (item.batchNumber ?? '').trim();
      final savedBatch = saved?['batch_id'] == null ||
              ((saved!['batch_number'] as String?) ?? '').trim().toLowerCase() !=
                  number.toLowerCase()
          ? null
          : await BatchService.getById(saved['batch_id'] as String, ex: txn);
      // Blank number (OPENING / oldest batch): kept, details never written.
      final batch = savedBatch != null && savedBatch.productId == product.id
          ? (number.isEmpty
              ? savedBatch
              : await _keepSavedBatch(txn, savedBatch, item, PurchaseBillItem.fromMap(saved!)))
          : number.isEmpty
          ? await BatchService.defaultBatch(product.id, ex: txn)
          : await BatchService.upsertByNumber(
              productId: product.id,
              batchNumber: number,
              expiryDate: item.expiryDate,
              manufactureDate: item.manufactureDate,
              mrp: item.mrp,
              // A free line (cost 0) keeps the batch's paid cost.
              purchaseCost: item.netCostPerUnit > 0 ? item.netCostPerUnit : null,
              salePrice: item.salePrice,
              ex: txn,
            );
      await BatchService.addStock(batch.id, item.quantity.round(), ex: txn);
      batchId = item.batchId = batch.id;
      await txn.update('purchase_bill_items', {'batch_id': batch.id},
          where: 'id = ?', whereArgs: [item.id]);
      stockAfter = (await ProductService.getProductById(product.id, ex: txn))!.stock;
    } else {
      stockAfter = stockBefore + item.quantity.round();
      await ProductService.updateProductStock(product.id, stockAfter, ex: txn);
    }
    await _writeStockTransaction(
      txn,
      productId: product.id,
      transactionType: 'purchase',
      referenceId: bill.id,
      quantityChange: item.quantity,
      stockBefore: stockBefore.toDouble(),
      stockAfter: stockAfter.toDouble(),
      unitCost: item.netCostPerUnit,
      transactionDate: bill.billDate,
      notes: notes,
      batchId: batchId,
    );
  }

  // Writes to [batch] only the details changed on the line since [before].
  static Future<ProductBatch> _keepSavedBatch(DatabaseExecutor txn,
      ProductBatch batch, PurchaseBillItem item, PurchaseBillItem before) async {
    final changes = <String, Object?>{
      if (item.expiryDate != before.expiryDate) 'expiry_date': item.expiryDate,
      if (item.manufactureDate != before.manufactureDate)
        'manufacture_date': item.manufactureDate,
      if (item.mrp != before.mrp) 'mrp': item.mrp,
      if (item.salePrice != before.salePrice) 'sale_price': item.salePrice,
      if (item.netCostPerUnit != before.netCostPerUnit && item.netCostPerUnit > 0)
        'purchase_cost': item.netCostPerUnit,
    };
    if (changes.isNotEmpty) {
      await txn.update('product_batches', changes,
          where: 'id = ?', whereArgs: [batch.id]);
    }
    return batch;
  }

  static Set<String> _productIds(List<PurchaseBillItem> items) =>
      items.map((i) => i.productId).whereType<String>().toSet();

  // Sets each product's purchase price / last purchase date from its latest
  // remaining final, non-deleted bill line, so deleting or editing a bill
  // never leaves a stale cost behind. No such line left → the price is kept
  // (it may have been entered by hand) and only the date is cleared.
  static Future<void> _refreshPurchaseInfo(
      DatabaseExecutor txn, Set<String> productIds) async {
    for (final productId in productIds) {
      final rows = await _latestLineRows(productId, ex: txn);
      if (rows.isEmpty) {
        await txn.update('products', {'last_purchase_date': null},
            where: 'id = ?', whereArgs: [productId]);
        continue;
      }
      // Price from the latest paid line: a free line (cost 0) never sets
      // it to 0; no paid line at all → the price stays as it is.
      final paid = await _latestLineRows(productId, paidOnly: true, ex: txn);
      await ProductService.updatePurchaseInfo(
        productId,
        purchasePrice: paid.isEmpty ? null : PurchaseBillItem.fromMap(paid.first).netCostPerUnit,
        lastPurchaseDate: DateTime.parse(rows.first['bill_date'] as String),
        ex: txn,
      );
    }
  }

  // The product's latest final, non-deleted purchase line (paid lines before
  // free ones on the same bill), with its bill date. [paidOnly]: skip free
  // lines (cost 0).
  static Future<List<Map<String, Object?>>> _latestLineRows(String productId,
      {bool paidOnly = false, DatabaseExecutor? ex}) async {
    final db = ex ?? await dbHelper.database;
    return db.rawQuery(
      'SELECT pbi.*, pb.bill_date AS bill_date FROM purchase_bill_items pbi '
      'JOIN purchase_bills pb ON pb.id = pbi.bill_id '
      'WHERE pbi.product_id = ? AND pb.deleted_at IS NULL '
      'AND COALESCE(pb.is_draft, 0) = 0 '
      '${paidOnly ? 'AND pbi.cost_per_unit > 0 ' : ''}'
      'ORDER BY pb.bill_date DESC, pb.created_at DESC, (pbi.cost_per_unit > 0) DESC, pbi.rowid DESC '
      'LIMIT 1',
      [productId],
    );
  }

  /// The product's latest final paid purchase line, e.g. to prefill a new
  /// line's cost and discount (product purchase price is already net of
  /// discount). Free lines are skipped so a new line never starts at 0.
  static Future<PurchaseBillItem?> getLatestPurchaseLine(String productId) async {
    final rows = await _latestLineRows(productId, paidOnly: true);
    return rows.isEmpty ? null : PurchaseBillItem.fromMap(rows.first);
  }

  // Batch-wise stock (BatchStockPlan.md D6), on save / finalise / edit only —
  // never on delete or restore, so a price set by hand is not reverted. The
  // product's batch / dates / MRP follow the next batch to sell
  // ([BatchService.syncProductDetails]). For each batch-tracked product
  // whose latest purchase line is on [bill] and whose sale rate / batch
  // details are new or changed, the sale rate becomes the selling price
  // (blank keeps the product's).
  static Future<void> _applyLatestBatchDetails(
      DatabaseExecutor txn, PurchaseBill bill,
      {Map<String, Map<String, Object?>> oldRows = const {}}) async {
    if (bill.isDraft) return;
    for (final productId in _productIds(bill.items)) {
      if (!await BatchService.tracksProduct(productId, ex: txn)) continue;
      await BatchService.syncProductDetails(productId, ex: txn); // a detail-only edit moves no stock
      final rows = await _latestLineRows(productId, ex: txn);
      if (rows.isEmpty || rows.first['bill_id'] != bill.id) continue;
      final latest = PurchaseBillItem.fromMap(rows.first);
      final old = oldRows[latest.id];
      if (old != null &&
          old['sale_price'] == rows.first['sale_price'] &&
          old['batch_number'] == rows.first['batch_number'] &&
          old['expiry_date'] == rows.first['expiry_date'] &&
          old['manufacture_date'] == rows.first['manufacture_date'] &&
          old['mrp'] == rows.first['mrp']) {
        continue;
      }
      await _writeLatestBatchDetails(txn, productId, latest);
    }
  }

  static Future<void> _writeLatestBatchDetails(DatabaseExecutor txn,
      String productId, PurchaseBillItem latest) async {
    if (latest.salePrice != null) {
      await txn.update('products', {'price': latest.salePrice},
          where: 'id = ?', whereArgs: [productId]);
    }
  }

  // Reverses a previously-applied purchase line's stock effect. Writes a
  // compensating row rather than mutating/deleting the original (D6).
  static Future<void> _reverseStock(DatabaseExecutor txn, {
    required String? productId,
    required double quantity,
    required DateTime referenceDate,
    required String billId,
    required String notes,
    String? batchId,
  }) async {
    if (productId == null) return;
    final product = await ProductService.getProductById(productId, ex: txn);
    if (product == null || product.unlimitedStock) return;

    final stockBefore = product.stock;
    int stockAfter;
    if (await BatchService.tracksProduct(product.id, ex: txn)) {
      // Out of the batch it went into; a line from before batch mode → the
      // product's default batch (where its stock was moved at turn-on).
      await BatchService.reconcileProduct(product.id, ex: txn);
      if (batchId == null || await BatchService.getById(batchId, ex: txn) == null) {
        batchId = (await BatchService.defaultBatch(product.id, ex: txn)).id;
      }
      await BatchService.addStock(batchId, -quantity.round(), ex: txn);
      stockAfter = (await ProductService.getProductById(product.id, ex: txn))!.stock;
    } else {
      batchId = null;
      stockAfter = stockBefore - quantity.round();
      await ProductService.updateProductStock(product.id, stockAfter, ex: txn);
    }
    await _writeStockTransaction(
      txn,
      productId: product.id,
      transactionType: 'adjustment',
      referenceId: billId,
      quantityChange: -quantity,
      stockBefore: stockBefore.toDouble(),
      stockAfter: stockAfter.toDouble(),
      transactionDate: referenceDate,
      notes: notes,
      batchId: batchId,
    );
  }

  static Future<void> _writeStockTransaction(DatabaseExecutor txn, {
    required String productId,
    required String transactionType,
    String? referenceId,
    required double quantityChange,
    required double stockBefore,
    required double stockAfter,
    double? unitCost,
    required DateTime transactionDate,
    String? notes,
    String? batchId,
  }) async {
    final tx = StockTransaction(
      id: const Uuid().v4(),
      productId: productId,
      transactionType: transactionType,
      referenceId: referenceId,
      quantityChange: quantityChange,
      stockBefore: stockBefore,
      stockAfter: stockAfter,
      unitCost: unitCost,
      transactionDate: transactionDate,
      notes: notes,
      batchId: batchId,
    );
    await txn.insert('stock_transactions', tx.toMap());
  }

  // ─────────────────────────────────────────────
  // Fetch Purchase Bill with Items + Payments
  static Future<PurchaseBill?> getPurchaseBillById(String id,
      {DatabaseExecutor? ex}) async {
    final db = ex ?? await dbHelper.database;
    final maps = await db.query(
      'purchase_bills',
      where: 'id = ? AND deleted_at IS NULL',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    final list = await _buildPurchaseBillList(maps, ex: ex);
    return list.isEmpty ? null : list.first;
  }

  static Future<List<PurchaseBill>> getAllPurchaseBills() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'purchase_bills',
      where: 'deleted_at IS NULL',
      orderBy: 'id DESC',
    );
    return _buildPurchaseBillList(maps);
  }

  /// Non-deleted bills dated [from]–[to] (whole days), for the reports.
  static Future<List<PurchaseBill>> getPurchaseBillsInRange(
      DateTime from, DateTime to) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'purchase_bills',
      where: 'deleted_at IS NULL AND bill_date >= ? AND bill_date <= ?',
      whereArgs: [AppDate.dateKeyStart(from), AppDate.dateKeyEnd(to)],
      orderBy: 'bill_date ASC, id ASC',
    );
    return _buildPurchaseBillList(maps);
  }

  // Search + status filter shared by the paged list and its count. [status]:
  // all | paid | partial | unpaid | draft; same rules as
  // PurchaseBillCalculator.paymentStatus, drafts only under 'draft'.
  static (String, List<Object?>) _listFilter(String searchQuery, String status) {
    const eps = InvoiceCalculator.moneyEpsilon;
    const paid = 'COALESCE((SELECT SUM(amount_paid) FROM supplier_payments '
        'WHERE bill_id = purchase_bills.id), 0)';
    final where = <String>[
      'deleted_at IS NULL',
      if (searchQuery.isNotEmpty)
        '(supplier_name LIKE ? OR bill_number LIKE ? OR id LIKE ?)',
      ...switch (status) {
        'draft' => ['is_draft = 1'],
        'unpaid' => ['COALESCE(is_draft, 0) = 0', '$paid <= $eps'],
        'paid' => ['COALESCE(is_draft, 0) = 0', '$paid > $eps', 'total_amount - $paid <= $eps'],
        'partial' => ['COALESCE(is_draft, 0) = 0', '$paid > $eps', 'total_amount - $paid > $eps'],
        _ => const <String>[],
      },
    ];
    return (
      where.join(' AND '),
      [if (searchQuery.isNotEmpty) ...List.filled(3, '%$searchQuery%')],
    );
  }

  // ─────────────────────────────────────────────
  // Paginated Purchase Bill Fetching (DB-level)
  static Future<List<PurchaseBill>> getPurchaseBillsPaginated({
    int page = 0,
    int pageSize = 50,
    String searchQuery = '',
    String status = 'all',
    String orderBy = 'bill_date',
    bool orderAscending = false,
  }) async {
    final db = await dbHelper.database;

    final (where, whereArgs) = _listFilter(searchQuery, status);

    final order = orderAscending ? 'ASC' : 'DESC';
    final orderClause = switch (orderBy) {
      'supplier_name' => 'supplier_name COLLATE NOCASE $order, id DESC',
      'total_amount' => 'total_amount $order, id DESC',
      _ => 'bill_date $order, id DESC',
    };

    final maps = await db.query(
      'purchase_bills',
      where: where,
      whereArgs: whereArgs,
      orderBy: orderClause,
      limit: pageSize,
      offset: page * pageSize,
    );

    return _buildPurchaseBillList(maps);
  }

  static Future<int> getPurchaseBillCount(
      {String searchQuery = '', String status = 'all'}) async {
    final db = await dbHelper.database;

    final (where, whereArgs) = _listFilter(searchQuery, status);

    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM purchase_bills WHERE $where',
      whereArgs,
    );
    return (result.first.values.first as int?) ?? 0;
  }

  // ─────────────────────────────────────────────
  // Soft Delete — reverses stock and writes a compensating reversal row to
  // stock_transactions rather than mutating/deleting the original rows (D6).
  static Future<void> softDeletePurchaseBill(String id) async {
    final bill = await getPurchaseBillById(id);
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      await txn.update(
        'purchase_bills',
        {'deleted_at': DateTime.now().toIso8601String()},
        where: 'id = ?',
        whereArgs: [id],
      );

      if (bill == null || bill.isDraft) return;
      for (var item in bill.items) {
        await _reverseStock(
          txn,
          productId: item.productId,
          quantity: item.quantity,
          referenceDate: DateTime.now(),
          billId: id,
          notes: 'bill soft-delete reversal',
          batchId: item.batchId,
        );
      }
      await _refreshPurchaseInfo(txn, _productIds(bill.items));
    });
  }

  // Restore re-applies the stock that soft-delete reversed (drafts never had
  // any applied).
  static Future<void> restorePurchaseBill(String id) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      // Only a bill still in trash restores — a repeat call (double-tap) is a
      // no-op instead of applying the stock again.
      final changed = await txn.update(
        'purchase_bills',
        {'deleted_at': null},
        where: 'id = ? AND deleted_at IS NOT NULL',
        whereArgs: [id],
      );
      if (changed == 0) return;

      final bill = await getPurchaseBillById(id, ex: txn);
      if (bill == null || bill.isDraft) return;
      for (var item in bill.items) {
        await _applyPurchase(txn, item, bill, notes: 'bill restore', saved: item.toMap());
      }
      await _refreshPurchaseInfo(txn, _productIds(bill.items));
    });
  }

  static Future<List<PurchaseBill>> getDeletedPurchaseBills() async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'purchase_bills',
      where: 'deleted_at IS NOT NULL',
      orderBy: 'deleted_at DESC',
    );
    return _buildPurchaseBillList(maps);
  }

  // ─────────────────────────────────────────────
  // Private helper: build PurchaseBill list from raw DB rows.
  // Items and payments are batch-loaded, 900 bills per query (no N+1).
  static Future<List<PurchaseBill>> _buildPurchaseBillList(
    List<Map<String, dynamic>> billMaps, {
    DatabaseExecutor? ex,
  }) async {
    if (billMaps.isEmpty) return [];

    final db = ex ?? await dbHelper.database;
    final ids = billMaps.map((m) => m['id'] as String).toList();

    final itemRows = await queryInChunks(
      ids,
      (chunk, ph) => db.rawQuery(
        'SELECT * FROM purchase_bill_items WHERE bill_id IN ($ph) '
        'ORDER BY bill_id, rowid ASC',
        chunk,
      ),
    );
    final itemsByBill = <String, List<PurchaseBillItem>>{};
    for (final row in itemRows) {
      final billId = row['bill_id'] as String;
      itemsByBill
          .putIfAbsent(billId, () => [])
          .add(PurchaseBillItem.fromMap(row));
    }

    final paymentRows = await queryInChunks(
      ids,
      (chunk, ph) => db.rawQuery(
        'SELECT * FROM supplier_payments WHERE bill_id IN ($ph) '
        'ORDER BY bill_id, date_paid ASC, rowid ASC',
        chunk,
      ),
    );
    final paymentsByBill = <String, List<SupplierPayment>>{};
    for (final row in paymentRows) {
      final billId = row['bill_id'] as String;
      paymentsByBill
          .putIfAbsent(billId, () => [])
          .add(SupplierPayment.fromMap(row));
    }

    return billMaps.map((map) {
      final id = map['id'] as String;
      return PurchaseBill(
        id: id,
        supplierId: map['supplier_id'] as String?,
        supplierName: map['supplier_name'] as String? ?? '',
        billNumber: map['bill_number'] as String?,
        billDate: DateTime.tryParse(map['bill_date'] as String? ?? '') ??
            DateTime.now(),
        notes: map['notes'] as String?,
        attachmentPath: map['attachment_path'] as String?,
        items: itemsByBill[id] ?? [],
        payments: paymentsByBill[id] ?? [],
        createdAt: map['created_at'] != null
            ? DateTime.tryParse(map['created_at'] as String)
            : null,
        isDraft: (map['is_draft'] as int? ?? 0) == 1,
        supplierGstin: map['supplier_gstin'] as String? ?? '',
        dueDate: map['due_date'] != null
            ? DateTime.tryParse(map['due_date'] as String)
            : null,
        reverseCharge: (map['reverse_charge'] as int? ?? 0) == 1,
      );
    }).toList();
  }
}
