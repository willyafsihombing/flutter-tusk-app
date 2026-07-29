abstract class CreateTaskEvent {}

class SubmitCreateTask extends CreateTaskEvent {
  final String title;
  final String description;
  final String dueDate;

  SubmitCreateTask({
    required this.title,
    required this.description,
    required this.dueDate,
  });
}
