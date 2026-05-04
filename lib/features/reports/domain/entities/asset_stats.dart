class AssetStatByStatus {
  final String status;
  final int count;

  const AssetStatByStatus({required this.status, required this.count});
}

class AssetStatByType {
  final int typeId;
  final String typeName;
  final int count;

  const AssetStatByType({
    required this.typeId,
    required this.typeName,
    required this.count,
  });
}

class AssetStats {
  final List<AssetStatByStatus> byStatus;
  final List<AssetStatByType> byType;

  const AssetStats({required this.byStatus, required this.byType});
}