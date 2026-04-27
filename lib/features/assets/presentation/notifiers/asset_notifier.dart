import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/asset.dart';
import '../providers/asset_providers.dart';

part 'asset_notifier.g.dart';

@riverpod
class AssetNotifier extends _$AssetNotifier {
  @override
  Future<List<Asset>> build() async {
    return ref.read(assetRepositoryProvider).getAssets();
  }

  Future<void> refresh({
    String? status,
    int? typeId,
    int? supplierId,
    int? locationId,
    String? search,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(assetRepositoryProvider).getAssets(
          status: status,
          typeId: typeId,
          supplierId: supplierId,
          locationId: locationId,
          search: search,
        ));
  }

  Future<void> createAsset({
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
    await ref.read(assetRepositoryProvider).createAsset(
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
    ref.invalidateSelf();
  }

  Future<void> updateAsset(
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
    await ref.read(assetRepositoryProvider).updateAsset(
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
    ref.invalidateSelf();
  }

  Future<void> deleteAsset(int id) async {
    await ref.read(assetRepositoryProvider).deleteAsset(id);
    ref.invalidateSelf();
  }
}