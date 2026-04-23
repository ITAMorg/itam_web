import '../entities/supplier.dart';

abstract interface class SupplierRepository {
  Future<List<Supplier>> getSuppliers();
  Future<Supplier> createSupplier({
    required String name,
    String? contactEmail,
    String? contactPhone,
    String? address,
  });
  Future<Supplier> updateSupplier(
    int id, {
    String? name,
    String? contactEmail,
    String? contactPhone,
    String? address,
  });
  Future<void> deleteSupplier(int id);
}