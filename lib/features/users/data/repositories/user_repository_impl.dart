import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDatasource _datasource;

  const UserRepositoryImpl(this._datasource);

  User _fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      email: json['email'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      role: json['role'] as String,
      isActive: json['isActive'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  @override
  Future<List<User>> getAllUsers() async {
    final data = await _datasource.getAllUsers();
    return data.map((e) => _fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<User> createUser({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String role,
  }) async {
    final data = await _datasource.createUser(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      role: role,
    );
    return _fromJson(data);
  }

  @override
  Future<User> updateUser(
    int id, {
    String? email,
    String? firstName,
    String? lastName,
    String? role,
    bool? isActive,
  }) async {
    final data = await _datasource.updateUser(
      id,
      email: email,
      firstName: firstName,
      lastName: lastName,
      role: role,
      isActive: isActive,
    );
    return _fromJson(data);
  }

  @override
  Future<void> deleteUser(int id) async {
    await _datasource.deleteUser(id);
  }
}