import '../entities/user.dart';

abstract interface class UserRepository {
  Future<List<User>> getAllUsers();
  Future<User> createUser({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String role,
  });
  Future<User> updateUser(
    int id, {
    String? email,
    String? firstName,
    String? lastName,
    String? role,
    bool? isActive,
  });
  Future<void> deleteUser(int id);
}