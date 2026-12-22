/// Batch-wise stock (BatchStockPlan.md).
abstract class BatchRepository {
  /// Turns the mode on, moving every stocked product's stock into batches.
  /// Returns how many products are batch-tracked.
  Future<int> enableBatchStockMode();
  Future<void> disableBatchStockMode();
}
