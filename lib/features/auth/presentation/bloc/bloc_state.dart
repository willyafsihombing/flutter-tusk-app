import 'package:flutter_task_app/features/auth/data/models/user_model.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthLoginSuccess extends AuthState {
  final UserModel user;
  AuthLoginSuccess(this.user);
}

class AuthRegisterSuccess extends AuthState {
  final UserModel user;
  AuthRegisterSuccess(this.user);
}

class AuthLoggedOut extends AuthState {}

class EmployeeListLoaded extends AuthState {
  final List<UserModel> employees;
  EmployeeListLoaded(this.employees);
}

class AuthActionSuccess extends AuthState {
  final String message;
  AuthActionSuccess(this.message);
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
