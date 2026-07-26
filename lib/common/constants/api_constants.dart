class ApiConstants {
  static const String baseUrl = 'http://192.168.158.28:8080/api';
  static const String loginUrl = 'http://192.168.158.28:8080/users/login';
  static const String registerUrl = 'http://192.168.158.28:8080/users';

  static const String employees = '$baseUrl/users/employee';
  static String userDelete(int id) => '$baseUrl/users/$id';

  static const String tasks = '$baseUrl/tasks';
  static String taskDetail(int id) => '$baseUrl/tasks/$id';
  static String taskSubmit(int id) => '$baseUrl/tasks/$id/submit';
  static String taskProgress(int id) => '$baseUrl/tasks/$id/progress';
  static String taskReview(int id) => '$baseUrl/tasks/$id/review';
  static String taskReject(int id) => '$baseUrl/tasks/$id/reject';
  static String taskRevise(int id) => '$baseUrl/tasks/$id/revise';
  static String taskAttachment(int id) => '$baseUrl/tasks/$id/attachment';
  static const String taskStats = '$baseUrl/tasks/stats';
}
