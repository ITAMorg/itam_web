import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/asset.dart';
import '../providers/asset_providers.dart';

part 'asset_detail_notifier.g.dart';

@riverpod
class AssetDetailNotifier extends _$AssetDetailNotifier {
  @override
  Future<Asset> build(int id) async {
    return ref.read(assetRepositoryProvider).getAssetById(id);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}