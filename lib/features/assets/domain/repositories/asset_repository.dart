import '../entities/asset.dart';

abstract interface class AssetRepository {
  Future<List<Asset>> getAssets({
    String? status,
    int? typeId,
    int? supplierId,
    int? locationId,
    String? search,
  });

  Future<Asset> getAssetById(int id);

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
  });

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
  });

  Future<void> deleteAsset(int id);
}