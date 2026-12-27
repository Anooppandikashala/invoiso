import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/models/supplier.dart';

class SupplierNotifier extends AutoDisposeAsyncNotifier<List<Supplier>> {
  @override
  Future<List<Supplier>> build() async {
    return ref.read(supplierRepositoryProvider).getAllSuppliers();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => ref.read(supplierRepositoryProvider).getAllSuppliers());
  }
}

// autoDispose: re-read on every open of the purchase bill form (its only
// reader), so it never shows another company's suppliers.
final suppliersProvider =
    AsyncNotifierProvider.autoDispose<SupplierNotifier, List<Supplier>>(SupplierNotifier.new);
