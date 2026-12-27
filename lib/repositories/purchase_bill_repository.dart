import 'package:invoiso/models/purchase_bill.dart';
import 'package:invoiso/models/purchase_bill_item.dart';

abstract class PurchaseBillRepository {
  Future<void> insertPurchaseBill(PurchaseBill bill);
  Future<void> updatePurchaseBill(PurchaseBill bill);
  Future<PurchaseBill?> getPurchaseBillById(String id);
  /// The product's latest final purchase line (null if never purchased).
  Future<PurchaseBillItem?> getLatestPurchaseLine(String productId);
  Future<List<PurchaseBill>> getAllPurchaseBills();
  /// [status]: all | paid | partial | unpaid | draft.
  Future<List<PurchaseBill>> getPurchaseBillsPaginated({
    int page = 0,
    int pageSize = 50,
    String searchQuery = '',
    String status = 'all',
    String orderBy = 'bill_date',
    bool orderAscending = false,
  });
  Future<int> getPurchaseBillCount(
      {String searchQuery = '', String status = 'all'});
  Future<void> softDeletePurchaseBill(String id);
  Future<void> restorePurchaseBill(String id);
  Future<List<PurchaseBill>> getDeletedPurchaseBills();

  /// Non-deleted bills dated [from]–[to] (whole days), for the purchase
  /// reports. Default filters [getAllPurchaseBills]; SQLite overrides it.
  Future<List<PurchaseBill>> getPurchaseBillsInRange(
      DateTime from, DateTime to) async {
    final start = DateTime(from.year, from.month, from.day);
    final end = DateTime(to.year, to.month, to.day + 1);
    return [
      for (final b in await getAllPurchaseBills())
        if (!b.billDate.isBefore(start) && b.billDate.isBefore(end)) b,
    ];
  }
}
