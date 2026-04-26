import 'package:dio/dio.dart';

class AssetTypeRemoteDatasource {
  final Dio _dio;

  const AssetTypeRemoteDatasource(this._dio);

  Future<List<dynamic>> getAssetTypes() async {
    final response = await _dio.get('/asset-types');
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> createAssetType({
    required String name,
    String? iconKey,
    String? colorKey,
  }) async {
    final response = await _dio.post(
      '/asset-types',
      data: {
        'name': name,
        if (iconKey != null) 'iconKey': iconKey,
        if (colorKey != null) 'colorKey': colorKey,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateAssetType(
    int id, {
    String? name,
    String? iconKey,
    String? colorKey,
  }) async {
    final response = await _dio.put(
      '/asset-types/$id',
      data: {
        if (name != null) 'name': name,
        if (iconKey != null) 'iconKey': iconKey,
        if (colorKey != null) 'colorKey': colorKey,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteAssetType(int id) async {
    await _dio.delete('/asset-types/$id');
  }
}