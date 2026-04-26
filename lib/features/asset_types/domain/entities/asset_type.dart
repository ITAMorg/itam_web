import 'package:freezed_annotation/freezed_annotation.dart';

part 'asset_type.freezed.dart';

@freezed
class AssetType with _$AssetType {
  const factory AssetType({
    required int id,
    required String name,
    required String iconKey,
    required String colorKey,
  }) = _AssetType;
}