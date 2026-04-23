import '../../domain/entities/supplier.dart';
import '../../domain/repositories/supplier_repository.dart';
import '../datasources/supplier_remote_datasource.dart';

class SupplierRepositoryImpl implements SupplierRepository {
  final SupplierRemoteDatasource _datasource;

  const SupplierRepositoryImpl(this._datasource);

  Supplier _fromJson(Map<String, dynamic> json) {
    return Supplier(
      id: json['id'] as int,
      name: json['name'] as String,
      contactEmail: json['contactEmail'] as String?,
      contactPhone: json['contactPhone'] as String?,
      address: json['address'] as String?,
    );
  }

  @override
  Future<List<Supplier>> getSuppliers() async {
    final data = await _datasource.getSuppliers();
    return data.map((e) => _fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<Supplier> createSupplier({
    required String name,
    String? contactEmail,
    String? contactPhone,
    String? address,
  }) async {
    final data = await _datasource.createSupplier(
      name: name,
      contactEmail: contactEmail,
      contactPhone: contactPhone,
      address: address,
    );
    return _fromJson(data);
  }

  @override
  Future<Supplier> updateSupplier(
    int id, {
    String? name,
    String? contactEmail,
    String? contactPhone,
    String? address,
  }) async {
    final data = await _datasource.updateSupplier(
      id,
      name: name,
      contactEmail: contactEmail,
      contactPhone: contactPhone,
      address: address,
    );
    return _fromJson(data);
  }

  @override
  Future<void> deleteSupplier(int id) async {
    await _datasource.deleteSupplier(id);
  }
}