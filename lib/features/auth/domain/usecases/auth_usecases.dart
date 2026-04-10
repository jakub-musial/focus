import 'package:myapp/features/auth/domain/entities/auth_entity.dart';
import 'package:myapp/features/auth/domain/repositories/auth_repository.dart';

class AuthUsecases {
  final AuthRepository _authRepository;

  AuthUsecases({required AuthRepository authRepository})
      : _authRepository = authRepository;

  Future<AuthEntity?> loginWithEmailAndPassword(
      {required String email, required String password}) async {
    try {
      return await _authRepository.loginWithEmailAndPassword(
          email: email, password: password);
    } catch (e) {
      throw ('Login error: $e');
    }
  }

  Future<AuthEntity?> registerWithEmailAndPassword(
      {required String name,
      required String email,
      required String password}) async {
    try {
      return await _authRepository.registerWithEmailAndPassword(
          name: name, email: email, password: password);
    } catch (e) {
      throw ('Registration error: $e');
    }
  }

  Future<void> logout() async {
    try {
      await _authRepository.logout();
    } catch (e) {
      throw ('Logout error: $e');
    }
  }

  Future<AuthEntity?> getCurrentUser() async {
    try {
      return await _authRepository.getCurrentUser();
    } catch (e) {
      throw ('Get current user error: $e');
    }
  }
}
