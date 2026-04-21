import '../entities/auth_user.dart';

abstract interface class AuthRepository {
  Future<AuthUser> login(String email, String password);
  Future<void> logout();
  Future<AuthUser?> getStoredSession();
}