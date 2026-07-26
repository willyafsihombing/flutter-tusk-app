abstract class AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  LoginRequested(this.email, this.password);
}

class RegisterRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String role;
  RegisterRequested(this.name, this.email, this.password, this.role);
}

class LogoutRequested extends AuthEvent {}

class FetchEmployees extends AuthEvent {}

class DeleteUserEvent extends AuthEvent {
  final int id;
  DeleteUserEvent(this.id);
}
