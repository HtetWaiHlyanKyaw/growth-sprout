// import 'package:equatable/equatable.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// part 'auth_state.dart';
//
// class AuthCubit extends Cubit<AuthState> {
//   AuthCubit() : super(AuthInitial());
// }

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/firebase_auth_error_handler.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repos/auth_repo.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AppUser? _currentUser;
  final AuthRepo authRepo;

  AuthCubit({required this.authRepo}) : super(AuthInitial());

  AppUser? get currentUser => _currentUser;

  Future<void> authCheck() async {
    emit(AuthCheckLoading());

    final AppUser? user = await authRepo.getCurrentUser();

    if (user != null) {
      _currentUser = user;
      emit(Authenticated(appUser: user));
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> login(String email, String password) async {
    try {
      emit(AuthLoading());
      final AppUser? user = await authRepo.loginWithEmailAndPassword(
        email,
        password,
      );

      if (user != null) {
        _currentUser = user;
        emit(Authenticated(appUser: user));
      } else {
        emit(Unauthenticated());
      }
    } on AuthException catch (e) {
      emit(AuthFail(error: e.message));
      emit(Unauthenticated());
    } catch (e) {
      emit(AuthFail(error: e.toString()));
      emit(Unauthenticated());
    }
  }

  Future<void> register(String email, String password, String name) async {
    try {
      emit(AuthLoading());
      final AppUser? user = await authRepo.registerWithEmailAndPassword(
        email,
        password,
        name,
      );

      if (user != null) {
        _currentUser = user;
        emit(Authenticated(appUser: user));
      } else {
        emit(Unauthenticated());
      }
    } on AuthException catch (e) {
      emit(AuthFail(error: e.message));
      emit(Unauthenticated());
    } catch (e) {
      emit(AuthFail(error: e.toString()));
      emit(Unauthenticated());
    }
  }

  Future<void> logout() async {
    emit(AuthLoading());
    await authRepo.logout();
    _currentUser = null;
    emit(Unauthenticated());
  }

  Future<String> forgotPassword(String email) async {
    try {
      emit(AuthLoading());
      final String message = await authRepo.sendPasswordResetEmail(email);
      return message;
    } catch (e) {
      emit(AuthFail(error: e.toString()));
      return e.toString();
    }
  }

  Future<void> deleteAccount() async {
    try {
      emit(AuthLoading());
      await authRepo.deleteAccount();
      emit(Unauthenticated());
    } catch (e) {
      emit(AuthFail(error: e.toString()));
      emit(Unauthenticated());
    }
  }
}
