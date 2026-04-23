import 'package:dio/dio.dart';

class LocationRemoteDatasource {
  final Dio _dio;

  const LocationRemoteDatasource(this._dio);

  Future<List<dynamic>> getLocations() async {
    final response = await _dio.get('/locations');
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> createLocation({
    required String name,
    required String building,
    required int floor,
  }) async {
    final response = await _dio.post(
      '/locations',
      data: {
        'name': name,
        'building': building,
        'floor': floor,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateLocation(
    int id, {
    String? name,
    String? building,
    int? floor,
  }) async {
    final response = await _dio.put(
      '/locations/$id',
      data: {
        if (name != null) 'name': name,
        if (building != null) 'building': building,
        if (floor != null) 'floor': floor,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteLocation(int id) async {
    await _dio.delete('/locations/$id');
  }
}