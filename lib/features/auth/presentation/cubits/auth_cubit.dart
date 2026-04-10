import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:myapp/features/auth/domain/entities/auth_entity.dart';
import 'package:myapp/features/auth/domain/usecases/auth_usecases.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthUsecases _authUsecases;
  AuthEntity? _currentUser;

  AuthCubit({required AuthUsecases authUsecases})
      : _authUsecases = authUsecases,
        super(AuthInitial());

  // check if user is already authenticated
  void checkAuth() async {
    final AuthEntity? user = await _authUsecases.getCurrentUser();

    if (user != null) {
      _currentUser = user;
      emit(Authenticated(user));
    } else {
      emit(Unauthenticated());
    }
  }

  // get current user
  AuthEntity? get currentUser => _currentUser;

  // login with email and password
  Future<void> login({required String email, required String password}) async {
    try {
      emit(AuthLoading());
      final user = await _authUsecases.loginWithEmailAndPassword(
          email: email, password: password);

      if (user != null) {
        _currentUser = user;
        emit(Authenticated(user));
      } else {
        emit(Unauthenticated());
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // register with email and password
  Future<void> register(
      {required String name,
      required String email,
      required String password}) async {
    try {
      emit(AuthLoading());
      final user = await _authUsecases.registerWithEmailAndPassword(
          name: name, email: email, password: password);

      if (user != null) {
        _currentUser = user;
        emit(Authenticated(user));
      } else {
        emit(Unauthenticated());
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // logout
  Future<void> logout() async {
    _authUsecases.logout();
    emit(Unauthenticated());
  }
}
