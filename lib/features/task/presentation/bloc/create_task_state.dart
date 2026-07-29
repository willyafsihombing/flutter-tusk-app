import 'package:flutter_task_app/features/task/data/models/task_models.dart';

abstract class CreateTaskState {}

class CreateTaskInitial extends CreateTaskState {}

class CreateTaskLoading extends CreateTaskState {}

class CreateTaskSuccess extends CreateTaskState {
  final TaskModel task;
  CreateTaskSuccess(this.task);
}

class CreateTaskFailure extends CreateTaskState {
  final String message;
  CreateTaskFailure(this.message);
}
