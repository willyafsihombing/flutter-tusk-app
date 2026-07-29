import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/features/task/data/repositories/task_repository.dart';
import 'package:flutter_task_app/features/task/presentation/bloc/create_task_event.dart';
import 'package:flutter_task_app/features/task/presentation/bloc/create_task_state.dart';

class CreateTaskBloc extends Bloc<CreateTaskEvent, CreateTaskState> {
  final TaskRepository repository;

  CreateTaskBloc(this.repository) : super(CreateTaskInitial()) {
    on<SubmitCreateTask>((event, emit) async {
      emit(CreateTaskLoading());
      try {
        final task = await repository.createTask(
          event.title,
          event.description,
          event.dueDate,
        );
        emit(CreateTaskSuccess(task));
      } catch (e) {
        emit(CreateTaskFailure(e.toString().replaceFirst('Exception:', '')));
      }
    });
  }
}
