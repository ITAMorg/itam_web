import '../../domain/entities/asset_stats.dart';

class AssetStatByStatusModel {
  final String status;
  final int count;

  const AssetStatByStatusModel({required this.status, required this.count});

  factory AssetStatByStatusModel.fromJson(Map<String, dynamic> json) {
    return AssetStatByStatusModel(
      status: json['status'] as String,
      count: json['count'] as int,
    );
  }

  AssetStatByStatus toEntity() =>
      AssetStatByStatus(status: status, count: count);
}

class AssetStatByTypeModel {
  final int typeId;
  final String typeName;
  final int count;

  const AssetStatByTypeModel({
    required this.typeId,
    required this.typeName,
    required this.count,
  });

  factory AssetStatByTypeModel.fromJson(Map<String, dynamic> json) {
    return AssetStatByTypeModel(
      typeId: json['typeId'] as int,
      typeName: json['typeName'] as String,
      count: json['count'] as int,
    );
  }

  AssetStatByType toEntity() =>
      AssetStatByType(typeId: typeId, typeName: typeName, count: count);
}

class AssetStatsModel {
  final List<AssetStatByStatusModel> byStatus;
  final List<AssetStatByTypeModel> byType;

  const AssetStatsModel({required this.byStatus, required this.byType});

  factory AssetStatsModel.fromJson(Map<String, dynamic> json) {
    return AssetStatsModel(
      byStatus: (json['byStatus'] as List)
          .map((e) => AssetStatByStatusModel.fromJson(e))
          .toList(),
      byType: (json['byType'] as List)
          .map((e) => AssetStatByTypeModel.fromJson(e))
          .toList(),
    );
  }

  AssetStats toEntity() => AssetStats(
        byStatus: byStatus.map((e) => e.toEntity()).toList(),
        byType: byType.map((e) => e.toEntity()).toList(),
      );
}