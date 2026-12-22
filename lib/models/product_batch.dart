import 'package:uuid/uuid.dart';

import 'package:invoiso/models/product.dart';

/// One batch of a product in batch-wise stock mode (BatchStockPlan.md).
/// Dates are ISO strings like product_metadata (month + year entries are
/// stored as the last day of the month).
class ProductBatch {
  final String id;
  final String productId;
  final String batchNumber;
  final String? expiryDate;
  final String? manufactureDate;
  final double? mrp;
  final double? purchaseCost; // tax-exclusive, after discount
  final double? salePrice; // null → product price
  final int stock;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  ProductBatch({
    String? id,
    required this.productId,
    required this.batchNumber,
    this.expiryDate,
    this.manufactureDate,
    this.mrp,
    this.purchaseCost,
    this.salePrice,
    this.stock = 0,
    DateTime? createdAt,
    this.updatedAt,
    this.deletedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  /// Expired on [today] (a batch is usable through its expiry day).
  /// Seed batch for stock with no batch of its own (BatchStockPlan.md D2).
  static const openingNumber = 'OPENING';

  /// A sale line's printed snapshot for this batch: number, expiry, mfg,
  /// MRP all from the batch (blank when it has none, so the product's newer
  /// details never print on an older batch). OPENING prints no number.
  ProductMetadata snapshotOn(ProductMetadata? current) {
    final m = current?.copy() ?? ProductMetadata(productId: productId);
    m.batchNumber = batchNumber == openingNumber ? null : batchNumber;
    m.expiryDate = expiryDate;
    m.manufactureDate = manufactureDate;
    m.mrp = mrp;
    return m;
  }

  bool isExpired(DateTime today) {
    final d = expiryDate == null ? null : DateTime.tryParse(expiryDate!);
    if (d == null) return false;
    return DateTime(d.year, d.month, d.day)
        .isBefore(DateTime(today.year, today.month, today.day));
  }

  factory ProductBatch.fromMap(Map<String, dynamic> map) => ProductBatch(
        id: map['id'] as String,
        productId: map['product_id'] as String,
        batchNumber: map['batch_number'] as String,
        expiryDate: map['expiry_date'] as String?,
        manufactureDate: map['manufacture_date'] as String?,
        mrp: (map['mrp'] as num?)?.toDouble(),
        purchaseCost: (map['purchase_cost'] as num?)?.toDouble(),
        salePrice: (map['sale_price'] as num?)?.toDouble(),
        stock: (map['stock'] as num?)?.toInt() ?? 0,
        createdAt: DateTime.parse(map['created_at'] as String),
        updatedAt: map['updated_at'] == null
            ? null
            : DateTime.parse(map['updated_at'] as String),
        deletedAt: map['deleted_at'] == null
            ? null
            : DateTime.parse(map['deleted_at'] as String),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'product_id': productId,
        'batch_number': batchNumber,
        'expiry_date': expiryDate,
        'manufacture_date': manufactureDate,
        'mrp': mrp,
        'purchase_cost': purchaseCost,
        'sale_price': salePrice,
        'stock': stock,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
        'deleted_at': deletedAt?.toIso8601String(),
      };
}

/// Batch reports (BatchStockPlan.md P7): a batch with its product and unit
/// cost (the batch's, else the product's purchase price).
class BatchStockRow {
  final ProductBatch batch;
  final String productName;
  final String unit;
  final double unitCost;
  const BatchStockRow(
      {required this.batch,
      required this.productName,
      this.unit = '',
      required this.unitCost});

  double get value => unitCost * batch.stock;
}
