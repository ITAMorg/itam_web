import 'package:dio/dio.dart';

class SupplierRemoteDatasource {
  final Dio _dio;

  const SupplierRemoteDatasource(this._dio);

  Future<List<dynamic>> getSuppliers() async {
    final response = await _dio.get('/suppliers');
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> createSupplier({
    required String name,
    String? contactEmail,
    String? contactPhone,
    String? address,
  }) async {
    final response = await _dio.post(
      '/suppliers',
      data: {
        'name': name,
        if (contactEmail != null) 'contactEmail': contactEmail,
        if (contactPhone != null) 'contactPhone': contactPhone,
        if (address != null) 'address': address,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateSupplier(
    int id, {
    String? name,
    String? contactEmail,
    String? contactPhone,
    String? address,
  }) async {
    final response = await _dio.put(
      '/suppliers/$id',
      data: {
        if (name != null) 'name': name,
        if (contactEmail != null) 'contactEmail': contactEmail,
        if (contactPhone != null) 'contactPhone': contactPhone,
        if (address != null) 'address': address,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteSupplier(int id) async {
    await _dio.delete('/suppliers/$id');
  }
}