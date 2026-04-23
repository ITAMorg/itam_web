import 'package:dio/dio.dart';

class UserRemoteDatasource {
  final Dio _dio;

  const UserRemoteDatasource(this._dio);

  Future<List<dynamic>> getAllUsers() async {
    final response = await _dio.get('/users');
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> createUser({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String role,
  }) async {
    final response = await _dio.post(
      '/users',
      data: {
        'email': email,
        'password': password,
        'firstName': firstName,
        'lastName': lastName,
        'role': role,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateUser(
    int id, {
    String? email,
    String? firstName,
    String? lastName,
    String? role,
    bool? isActive,
  }) async {
    final response = await _dio.put(
      '/users/$id',
      data: {
        if (email != null) 'email': email,
        if (firstName != null) 'firstName': firstName,
        if (lastName != null) 'lastName': lastName,
        if (role != null) 'role': role,
        if (isActive != null) 'isActive': isActive,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteUser(int id) async {
    await _dio.delete('/users/$id');
  }
}