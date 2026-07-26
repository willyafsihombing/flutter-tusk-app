import 'dart:convert';

import 'package:flutter_task_app/common/constants/api_constants.dart';
import 'package:flutter_task_app/common/utils/api_service.dart';
import 'package:flutter_task_app/features/task/data/models/task_models.dart';

class TaskRepository {
  Future<List<TaskModel>> getAllTasks() async {
    final response = await ApiService.get(ApiConstants.tasks);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List data = body['data'];
      return data.map((json) => TaskModel.fromJson(json)).toList();
    }
    throw Exception(_parseError(response.body));
  }

  Future<TaskModel> getTaskDetail(int id) async {
    final response = await ApiService.get(ApiConstants.taskDetail(id));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return TaskModel.fromJson(body['data']);
    }
    throw Exception(_parseError(response.body));
  }

  Future<List<TaskModel>> getTasksByUserID(int userID) async {
    final response = await ApiService.get(
      '${ApiConstants.baseUrl}/tasks/user/$userID',
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List data = body['data'];
      return data.map((json) => TaskModel.fromJson(json)).toList();
    }
    throw Exception(_parseError(response.body));
  }

  Future<TaskStatsModel> getTaskStats() async {
    final response = await ApiService.get(ApiConstants.taskStats);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return TaskStatsModel.fromJson(body['data']);
    }
    throw Exception(_parseError(response.body));
  }

  String _parseError(String reponseBody) {
    try {
      final body = jsonDecode(reponseBody);
      return body['error'] ?? 'Terjadi kesalahan';
    } catch (_) {
      return 'Terjadi kesalahan';
    }
  }
}
