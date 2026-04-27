import 'package:dio/dio.dart';

class AssetRemoteDatasource {
  final Dio _dio;

  const AssetRemoteDatasource(this._dio);

  Future<List<dynamic>> getAssets({
    String? status,
    int? typeId,
    int? supplierId,
    int? locationId,
    String? search,
  }) async {
    final response = await _dio.get(
      '/assets',
      queryParameters: {
        if (status != null) 'status': status,
        if (typeId != null) 'typeId': typeId,
        if (supplierId != null) 'supplierId': supplierId,
        if (locationId != null) 'locationId': locationId,
        if (search != null && search.isNotEmpty) 'search': search,
      },
    );
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> getAssetById(int id) async {
    final response = await _dio.get('/assets/$id');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createAsset({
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
    final response = await _dio.post(
      '/assets',
      data: {
        'name': name,
        if (serialNumber != null) 'serialNumber': serialNumber,
        if (brand != null) 'brand': brand,
        if (model != null) 'model': model,
        if (status != null) 'status': status,
        if (purchaseDate != null) 'purchaseDate': purchaseDate,
        if (warrantyEnd != null) 'warrantyEnd': warrantyEnd,
        'typeId': typeId,
        if (supplierId != null) 'supplierId': supplierId,
        if (locationId != null) 'locationId': locationId,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateAsset(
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
    final response = await _dio.put(
      '/assets/$id',
      data: {
        if (name != null) 'name': name,
        if (serialNumber != null) 'serialNumber': serialNumber,
        if (brand != null) 'brand': brand,
        if (model != null) 'model': model,
        if (status != null) 'status': status,
        if (purchaseDate != null) 'purchaseDate': purchaseDate,
        if (warrantyEnd != null) 'warrantyEnd': warrantyEnd,
        if (typeId != null) 'typeId': typeId,
        if (supplierId != null) 'supplierId': supplierId,
        if (locationId != null) 'locationId': locationId,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteAsset(int id) async {
    await _dio.delete('/assets/$id');
  }
}