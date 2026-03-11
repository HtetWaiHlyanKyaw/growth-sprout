// part of 'auth_cubit.dart';
//
// sealed class AuthState extends Equatable {
//   const AuthState();
// }
//
// final class AuthInitial extends AuthState {
//   @override
//   List<Object> get props => [];
// }

import '../../domain/entities/app_user.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthCheckLoading extends AuthState {}

class Authenticated extends AuthState {
  AppUser appUser;

  Authenticated({required this.appUser});
}

class Unauthenticated extends AuthState {}

class AuthFail extends AuthState {
  String error;

  AuthFail({required this.error});
}
