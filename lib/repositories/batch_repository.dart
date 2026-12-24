import 'package:invoiso/models/product_batch.dart';

/// Batch-wise stock (BatchStockPlan.md).
abstract class BatchRepository {
  /// The product's batches, earliest expiry first (BatchService.fefoSort).
  Future<List<ProductBatch>> listForProduct(String productId);
  /// Batches a sale can pick from, earliest expiry first (stock moved into
  /// batches first); null when the product isn't batch-tracked.
  Future<List<ProductBatch>?> batchesForSale(String productId);
  /// Set a batch's stock to [newQty] (logged adjustment with [reason]).
  Future<void> adjustBatch(String batchId, int newQty, {String? reason});
  /// Save a batch's details; false when its number is taken.
  Future<bool> updateBatch(ProductBatch batch);
  /// New batch with opening stock; false when its number is taken.
  Future<bool> addBatch(ProductBatch batch, int openingQty);
  /// Remove an empty batch; false when it still holds stock.
  Future<bool> deleteBatch(String batchId);
  /// Per-product opt-out flag (D1).
  Future<bool> isTrackingOn(String productId);
  Future<void> setTracking(String productId, bool on);
  /// (product name, batch) for every live batch, for the Batches CSV.
  Future<List<(String, ProductBatch)>> allBatchesForExport();
  /// Batch reports: live batches holding stock, with unit cost (P7).
  Future<List<BatchStockRow>> batchStockRows();
  /// Mode on and the product keeps batches.
  Future<bool> tracksProduct(String productId);
  /// Turns the mode on, moving every stocked product's stock into batches.
  /// Returns how many products are batch-tracked.
  Future<int> enableBatchStockMode();
  Future<void> disableBatchStockMode();
}
