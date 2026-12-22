import 'package:invoiso/database/batch_service.dart';
import 'package:invoiso/repositories/batch_repository.dart';

class SqliteBatchRepository implements BatchRepository {
  @override
  Future<int> enableBatchStockMode() => BatchService.enableMode();
  @override
  Future<void> disableBatchStockMode() => BatchService.disableMode();
}
