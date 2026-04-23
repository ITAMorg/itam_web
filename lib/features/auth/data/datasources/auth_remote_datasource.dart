import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../../core/network/token_store.dart';

class AuthRemoteDatasource {
  final Dio _dio;
  final FlutterSecureStorage _storage;

  const AuthRemoteDatasource(this._dio, this._storage);

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _dio.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<void> saveSession({
    required String accessToken,
    required String refreshToken,
    required String userId,
    required String userName,
    required String userEmail,
    required String userRole,
  }) async {
    // Stocke en mémoire immédiatement
    TokenStore.set(accessToken);

    // Stocke aussi dans le storage pour la persistance
    await _storage.write(key: 'accessToken', value: accessToken);
    await _storage.write(key: 'refreshToken', value: refreshToken);
    await _storage.write(key: 'userId', value: userId);
    await _storage.write(key: 'userName', value: userName);
    await _storage.write(key: 'userEmail', value: userEmail);
    await _storage.write(key: 'userRole', value: userRole);
  }

  Future<Map<String, String?>> getStoredSession() async {
    final accessToken = await _storage.read(key: 'accessToken');

    // Restaure en mémoire si trouvé dans le storage
    if (accessToken != null) {
      TokenStore.set(accessToken);
    }

    return {
      'accessToken': accessToken,
      'refreshToken': await _storage.read(key: 'refreshToken'),
      'userId': await _storage.read(key: 'userId'),
      'userName': await _storage.read(key: 'userName'),
      'userEmail': await _storage.read(key: 'userEmail'),
      'userRole': await _storage.read(key: 'userRole'),
    };
  }

  Future<void> clearSession() async {
    TokenStore.clear();
    await _storage.deleteAll();
  }
}