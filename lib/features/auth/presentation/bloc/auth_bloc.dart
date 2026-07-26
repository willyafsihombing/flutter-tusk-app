import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/features/auth/data/repositories/auth_repository.dart';
import 'package:flutter_task_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_task_app/features/auth/presentation/bloc/bloc_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final result = await repository.login(event.email, event.password);
        emit(AuthLoginSuccess(result.user));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    on<RegisterRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await repository.register(
          event.email,
          event.password,
          event.role,
        );
        emit(AuthRegisterSuccess(user));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    on<LogoutRequested>((event, emit) async {
      await repository.logout();
      emit(AuthLoggedOut());
    });

    on<FetchEmployees>((event, emit) async {
      emit(AuthLoading());
      try {
        final employees = await repository.getEmployees();
        emit(EmployeeListLoaded(employees));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    on<DeleteUserEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        await repository.deleteUser(event.id);
        emit(AuthActionSuccess('User Berhasil Dihapus'));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });
  }
}
