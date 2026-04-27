import '../../../asset_types/domain/entities/asset_type.dart';
import '../../../suppliers/domain/entities/supplier.dart';
import '../../../sectors/domain/entities/location.dart';
import '../../domain/entities/asset.dart';
import '../../domain/repositories/asset_repository.dart';
import '../datasources/asset_remote_datasource.dart';

class AssetRepositoryImpl implements AssetRepository {
  final AssetRemoteDatasource _datasource;

  const AssetRepositoryImpl(this._datasource);

  AssetType _assetTypeFromJson(Map<String, dynamic> json) {
    return AssetType(
      id: json['id'] as int,
      name: json['name'] as String,
      iconKey: json['iconKey'] as String,
      colorKey: json['colorKey'] as String,
    );
  }

  Supplier _supplierFromJson(Map<String, dynamic> json) {
    return Supplier(
      id: json['id'] as int,
      name: json['name'] as String,
      contactEmail: json['contactEmail'] as String?,
      contactPhone: json['contactPhone'] as String?,
      address: json['address'] as String?,
    );
  }

  Location _locationFromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'] as int,
      name: json['name'] as String,
      building: json['building'] as String,
      floor: json['floor'] as int,
    );
  }

  Asset _fromJson(Map<String, dynamic> json) {
    return Asset(
      id: json['id'] as int,
      name: json['name'] as String,
      serialNumber: json['serialNumber'] as String?,
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      status: json['status'] as String,
      purchaseDate: DateTime.parse(json['purchaseDate'] as String),
      warrantyEnd: json['warrantyEnd'] != null
          ? DateTime.parse(json['warrantyEnd'] as String)
          : null,
      type: _assetTypeFromJson(json['type'] as Map<String, dynamic>),
      supplier: json['supplier'] != null
          ? _supplierFromJson(json['supplier'] as Map<String, dynamic>)
          : null,
      location: json['location'] != null
          ? _locationFromJson(json['location'] as Map<String, dynamic>)
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      tickets: json['tickets'] != null
          ? List<Map<String, dynamic>>.from(json['tickets'] as List)
          : null,
      history: json['history'] != null
          ? List<Map<String, dynamic>>.from(json['history'] as List)
          : null,
    );
  }

  @override
  Future<List<Asset>> getAssets({
    String? status,
    int? typeId,
    int? supplierId,
    int? locationId,
    String? search,
  }) async {
    final data = await _datasource.getAssets(
      status: status,
      typeId: typeId,
      supplierId: supplierId,
      locationId: locationId,
      search: search,
    );
    return data.map((e) => _fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<Asset> getAssetById(int id) async {
    final data = await _datasource.getAssetById(id);
    return _fromJson(data);
  }

  @override
  Future<Asset> createAsset({
    required String name,
    String? serialNumber,
    String? brand,
    String? model,
    String? status,
    String? purchaseDate,
    String? warrantyEnd,
    required int typeId,
    int? supplierId,
    int? locationId,
  }) async {
    final data = await _datasource.createAsset(
      name: name,
      serialNumber: serialNumber,
      brand: brand,
      model: model,
      status: status,
      purchaseDate: purchaseDate,
      warrantyEnd: warrantyEnd,
      typeId: typeId,
      supplierId: supplierId,
      locationId: locationId,
    );
    return _fromJson(data);
  }

  @override
  Future<Asset> updateAsset(
    int id, {
    String? name,
    String? serialNumber,
    String? brand,
    String? model,
    String? status,
    String? purchaseDate,
    String? warrantyEnd,
    int? typeId,
    int? supplierId,
    int? locationId,
  }) async {
    final data = await _datasource.updateAsset(
      id,
      name: name,
      serialNumber: serialNumber,
      brand: brand,
      model: model,
      status: status,
      purchaseDate: purchaseDate,
      warrantyEnd: warrantyEnd,
      typeId: typeId,
      supplierId: supplierId,
      locationId: locationId,
    );
    return _fromJson(data);
  }

  @override
  Future<void> deleteAsset(int id) async {
    await _datasource.deleteAsset(id);
  }
}