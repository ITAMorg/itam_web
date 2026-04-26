import '../entities/asset_type.dart';

abstract interface class AssetTypeRepository {
  Future<List<AssetType>> getAssetTypes();
  Future<AssetType> createAssetType({
    required String name,
    String? iconKey,
    String? colorKey,
  });
  Future<AssetType> updateAssetType(
    int id, {
    String? name,
    String? iconKey,
    String? colorKey,
  });
  Future<void> deleteAssetType(int id);
}