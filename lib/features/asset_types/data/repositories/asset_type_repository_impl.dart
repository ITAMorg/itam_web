import '../../domain/entities/asset_type.dart';
import '../../domain/repositories/asset_type_repository.dart';
import '../datasources/asset_type_remote_datasource.dart';

class AssetTypeRepositoryImpl implements AssetTypeRepository {
  final AssetTypeRemoteDatasource _datasource;

  const AssetTypeRepositoryImpl(this._datasource);

  AssetType _fromJson(Map<String, dynamic> json) {
    return AssetType(
      id: json['id'] as int,
      name: json['name'] as String,
      iconKey: json['iconKey'] as String,
      colorKey: json['colorKey'] as String,
    );
  }

  @override
  Future<List<AssetType>> getAssetTypes() async {
    final data = await _datasource.getAssetTypes();
    return data.map((e) => _fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<AssetType> createAssetType({
    required String name,
    String? iconKey,
    String? colorKey,
  }) async {
    final data = await _datasource.createAssetType(
      name: name,
      iconKey: iconKey,
      colorKey: colorKey,
    );
    return _fromJson(data);
  }

  @override
  Future<AssetType> updateAssetType(
    int id, {
    String? name,
    String? iconKey,
    String? colorKey,
  }) async {
    final data = await _datasource.updateAssetType(
      id,
      name: name,
      iconKey: iconKey,
      colorKey: colorKey,
    );
    return _fromJson(data);
  }

  @override
  Future<void> deleteAssetType(int id) async {
    await _datasource.deleteAssetType(id);
  }
}