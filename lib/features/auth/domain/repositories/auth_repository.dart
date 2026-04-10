import 'package:myapp/features/auth/domain/entities/auth_entity.dart';

abstract class AuthRepository {
  Future<AuthEntity?> loginWithEmailAndPassword(
      {required String email, required String password});
  Future<AuthEntity?> registerWithEmailAndPassword(
      {required String name, required String email, required String password});
  Future<void> logout();
  Future<AuthEntity?> getCurrentUser();
}
