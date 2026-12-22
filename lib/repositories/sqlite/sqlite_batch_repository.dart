import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/models/product_batch.dart';
import 'package:invoiso/repositories/batch_repository.dart';

class SqliteBatchRepository implements BatchRepository {
  @override
  Future<List<ProductBatch>> listForProduct(String productId) =>
      BatchService.listForProduct(productId);
  @override
  Future<List<ProductBatch>?> batchesForSale(String productId) =>
      BatchService.batchesForSale(productId);
  @override
  Future<void> adjustBatch(String batchId, int newQty, {String? reason}) =>
      BatchService.adjustBatch(batchId, newQty, reason: reason);
  @override
  Future<bool> updateBatch(ProductBatch batch) => BatchService.updateBatch(batch);
  @override
  Future<bool> addBatch(ProductBatch batch, int openingQty) =>
      BatchService.addBatch(batch, openingQty);
  @override
  Future<bool> deleteBatch(String batchId) => BatchService.deleteBatch(batchId);
  @override
  Future<bool> isTrackingOn(String productId) => BatchService.isTrackingOn(productId);
  @override
  Future<void> setTracking(String productId, bool on) =>
      BatchService.setTracking(productId, on);
  @override
  Future<List<(String, ProductBatch)>> allBatchesForExport() =>
      BatchService.allBatchesForExport();
  @override
  Future<List<BatchStockRow>> batchStockRows() => BatchService.batchStockRows();
  @override
  Future<bool> tracksProduct(String productId) =>
      BatchService.tracksProduct(productId);
  @override
  Future<int> enableBatchStockMode() => BatchService.enableMode();
  @override
  Future<void> disableBatchStockMode() => BatchService.disableMode();
}
