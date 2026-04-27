import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../asset_types/domain/entities/asset_type.dart';
import '../../../suppliers/domain/entities/supplier.dart';
import '../../../sectors/domain/entities/location.dart';

part 'asset.freezed.dart';

@freezed
class Asset with _$Asset {
  const factory Asset({
    required int id,
    required String name,
    String? serialNumber,
    String? brand,
    String? model,
    required String status,
    required DateTime purchaseDate,
    DateTime? warrantyEnd,
    required AssetType type,
    Supplier? supplier,
    Location? location,
    required DateTime createdAt,
    required DateTime updatedAt,
    List<Map<String, dynamic>>? tickets,
    List<Map<String, dynamic>>? history,
  }) = _Asset;
}