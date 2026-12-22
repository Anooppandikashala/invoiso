import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/models/product.dart';

void main() {
  test('stockEditAdminOnly defaults off, including in configs saved before it',
      () {
    expect(const ProductColumnsConfig().stockEditAdminOnly, isFalse);
    expect(ProductColumnsConfig.fromJson({'purchasePriceAdminOnly': true})
        .stockEditAdminOnly, isFalse);
  });

  test('stockEditAdminOnly survives JSON and copyWith', () {
    final on = const ProductColumnsConfig().copyWith(stockEditAdminOnly: true);
    expect(ProductColumnsConfig.fromJson(on.toJson()).stockEditAdminOnly, isTrue);
    expect(on.copyWith(stock: false).stockEditAdminOnly, isTrue);
  });

  test('metaMrp defaults on, including in configs saved before it', () {
    expect(const ProductColumnsConfig().metaMrp, isTrue);
    expect(ProductColumnsConfig.fromJson({'metaNotes': false}).metaMrp, isTrue);
    final off = const ProductColumnsConfig().copyWith(metaMrp: false);
    expect(ProductColumnsConfig.fromJson(off.toJson()).metaMrp, isFalse);
  });

  test('ProductMetadata mrp: map round trip, line snapshot, isEmpty', () {
    final m = ProductMetadata.fromMap({'product_id': 'p', 'mrp': 120});
    expect(m.mrp, 120.0);
    expect(m.isEmpty, isFalse);
    expect(ProductMetadata.fromJsonString(jsonEncode(m.toMap()))!.mrp, 120.0);
    expect(ProductMetadata(productId: 'p').isEmpty, isTrue);
  });
}
