import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/user.dart';
import '../providers/user_providers.dart';

part 'user_notifier.g.dart';

@riverpod
class UserNotifier extends _$UserNotifier {
  @override
  Future<List<User>> build() async {
    return ref.read(userRepositoryProvider).getAllUsers();
  }

  Future<void> createUser({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String role,
  }) async {
    await ref.read(userRepositoryProvider).createUser(
          email: email,
          password: password,
          firstName: firstName,
          lastName: lastName,
          role: role,
        );
    ref.invalidateSelf();
  }

  Future<void> updateUser(
    int id, {
    String? email,
    String? firstName,
    String? lastName,
    String? role,
    bool? isActive,
  }) async {
    await ref.read(userRepositoryProvider).updateUser(
          id,
          email: email,
          firstName: firstName,
          lastName: lastName,
          role: role,
          isActive: isActive,
        );
    ref.invalidateSelf();
  }

  Future<void> deleteUser(int id) async {
    await ref.read(userRepositoryProvider).deleteUser(id);
    ref.invalidateSelf();
  }
}