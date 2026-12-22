import 'package:invoiso/models/product_batch.dart';

/// Batch-wise stock (BatchStockPlan.md).
abstract class BatchRepository {
  /// The product's batches, earliest expiry first (BatchService.fefoSort).
  Future<List<ProductBatch>> listForProduct(String productId);
  /// Mode on and the product keeps batches.
  Future<bool> tracksProduct(String productId);
  /// Turns the mode on, moving every stocked product's stock into batches.
  /// Returns how many products are batch-tracked.
  Future<int> enableBatchStockMode();
  Future<void> disableBatchStockMode();
}
