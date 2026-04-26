import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/asset_type.dart';
import '../providers/asset_type_providers.dart';

part 'asset_type_notifier.g.dart';

@riverpod
class AssetTypeNotifier extends _$AssetTypeNotifier {
  @override
  Future<List<AssetType>> build() async {
    return ref.read(assetTypeRepositoryProvider).getAssetTypes();
  }

  Future<void> createAssetType({
    required String name,
    String? iconKey,
    String? colorKey,
  }) async {
    await ref.read(assetTypeRepositoryProvider).createAssetType(
          name: name,
          iconKey: iconKey,
          colorKey: colorKey,
        );
    ref.invalidateSelf();
  }

  Future<void> updateAssetType(
    int id, {
    String? name,
    String? iconKey,
    String? colorKey,
  }) async {
    await ref.read(assetTypeRepositoryProvider).updateAssetType(
          id,
          name: name,
          iconKey: iconKey,
          colorKey: colorKey,
        );
    ref.invalidateSelf();
  }

  Future<void> deleteAssetType(int id) async {
    await ref.read(assetTypeRepositoryProvider).deleteAssetType(id);
    ref.invalidateSelf();
  }
}