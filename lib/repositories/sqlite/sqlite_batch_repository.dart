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
  Future<bool> tracksProduct(String productId) =>
      BatchService.tracksProduct(productId);
  @override
  Future<int> enableBatchStockMode() => BatchService.enableMode();
  @override
  Future<void> disableBatchStockMode() => BatchService.disableMode();
}
