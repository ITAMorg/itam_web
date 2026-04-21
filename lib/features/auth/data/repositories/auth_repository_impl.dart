import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _datasource;

  const AuthRepositoryImpl(this._datasource);

  @override
  Future<AuthUser> login(String email, String password) async {
    final data = await _datasource.login(email, password);

    final accessToken = data['accessToken'] as String;
    final refreshToken = data['refreshToken'] as String;
    final userJson = data['user'] as Map<String, dynamic>;

    final user = AuthUser(
      id: userJson['id'].toString(),
      name: (userJson['name'] ?? '').toString(),
      email: (userJson['email'] ?? '').toString(),
      role: (userJson['role'] ?? '').toString(),
      accessToken: accessToken,
      refreshToken: refreshToken,
    );

    await _datasource.saveSession(
      accessToken: accessToken,
      refreshToken: refreshToken,
      userId: user.id,
      userName: user.name,
      userEmail: user.email,
      userRole: user.role,
    );

    return user;
  }

  @override
  Future<void> logout() async {
    await _datasource.clearSession();
  }

  @override
  Future<AuthUser?> getStoredSession() async {
    final session = await _datasource.getStoredSession();
    final accessToken = session['accessToken'];

    if (accessToken == null || session['userId'] == null) return null;

    return AuthUser(
      id: session['userId']!,
      name: session['userName'] ?? '',
      email: session['userEmail'] ?? '',
      role: session['userRole'] ?? '',
      accessToken: accessToken,
      refreshToken: session['refreshToken'] ?? '',
    );
  }
}