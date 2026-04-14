import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_state.dart';
import '../repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';
import '../../../core/utils/app_logger.dart';


class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;
  UserRole _selectedRole = UserRole.user;

  AuthCubit(this.repository) : super(const UnauthenticatedState()) {
    _sub = repository.authStateChanges().listen((user) {
      if (user != null) {
        appLogger.i('AuthCubit.authState -> authenticated');
        emit(AuthenticatedState(_selectedRole));
      } else {
        appLogger.i('AuthCubit.authState -> unauthenticated');
        emit(const UnauthenticatedState());
      }
    });
  }

  late final StreamSubscription<User?> _sub;

  Future<void> loginAs(UserRole role) async {
    appLogger.i('AuthCubit.loginAs', error: {'role': role.name});
    emit(const AuthenticatingState());
    await Future.delayed(const Duration(milliseconds: 600));
    emit(AuthenticatedState(role));
  }

  void setRole(UserRole role) {
    appLogger.i('AuthCubit.setRole', error: {'role': role.name});
    _selectedRole = role;
  }

  Future<void> logout() async {
    appLogger.i('AuthCubit.logout');
    await repository.logout();
  }

  Future<void> signInWithEmail(String email, String password) async {
    appLogger.i('AuthCubit.signInWithEmail start');
    emit(const AuthenticatingState());
    try {
      await repository.login(email, password);
    } catch (_) {
      appLogger.e('AuthCubit.signInWithEmail error');
      emit(const UnauthenticatedState());
      rethrow;
    }
  } 

  Future<void> signUpWithEmail(String email, String password) async {
    appLogger.i('AuthCubit.signUpWithEmail start');
    emit(const AuthenticatingState());
    try {
      await repository.signup(email, password);
    } catch (_) {
      appLogger.e('AuthCubit.signUpWithEmail error');
      emit(const UnauthenticatedState());
      rethrow;
    }
  }

  Future<void> signInWithGoogle() async {
    appLogger.i('AuthCubit.signInWithGoogle start');
    emit(const AuthenticatingState());
    try {
      await repository.signInWithGoogle();
    } catch (_) {
      appLogger.e('AuthCubit.signInWithGoogle error');
      emit(const UnauthenticatedState());
      rethrow;
    }
  }

  @override
  Future<void> close() async {
    await _sub.cancel();
    return super.close();
  }
}
