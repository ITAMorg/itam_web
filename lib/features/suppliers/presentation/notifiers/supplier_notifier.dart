import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/supplier.dart';
import '../providers/supplier_providers.dart';

part 'supplier_notifier.g.dart';

@riverpod
class SupplierNotifier extends _$SupplierNotifier {
  @override
  Future<List<Supplier>> build() async {
    return ref.read(supplierRepositoryProvider).getSuppliers();
  }

  Future<void> createSupplier({
    required String name,
    String? contactEmail,
    String? contactPhone,
    String? address,
  }) async {
    await ref.read(supplierRepositoryProvider).createSupplier(
          name: name,
          contactEmail: contactEmail,
          contactPhone: contactPhone,
          address: address,
        );
    ref.invalidateSelf();
  }

  Future<void> updateSupplier(
    int id, {
    String? name,
    String? contactEmail,
    String? contactPhone,
    String? address,
  }) async {
    await ref.read(supplierRepositoryProvider).updateSupplier(
          id,
          name: name,
          contactEmail: contactEmail,
          contactPhone: contactPhone,
          address: address,
        );
    ref.invalidateSelf();
  }

  Future<void> deleteSupplier(int id) async {
    await ref.read(supplierRepositoryProvider).deleteSupplier(id);
    ref.invalidateSelf();
  }
}