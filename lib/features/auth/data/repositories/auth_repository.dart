import 'dart:convert';

import 'package:flutter_task_app/common/constants/api_constants.dart';
import 'package:flutter_task_app/common/utils/api_service.dart';
import 'package:flutter_task_app/common/utils/token_storage.dart';
import 'package:flutter_task_app/features/auth/data/models/user_model.dart';

class AuthRepository {
  Future<LoginResult> login(String email, String password) async {
    final response = await ApiService.post(ApiConstants.loginUrl, {
      'email': email,
      'password': password,
    }, withAuth: false);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final result = LoginResult.fromJson(body);
      await TokenStorage.saveToken(result.token);
      return result;
    }
    throw Exception(_parseError(response.body));
  }

  Future<UserModel> register(String name, String email, String password) async {
    final response = await ApiService.post(ApiConstants.registerUrl, {
      'name': name,
      'email': email,
      'password': password,
      'role': 'Employee',
    }, withAuth: false);

    if (response.statusCode == 201) {
      final body = jsonDecode(response.body);
      return UserModel.fromJson(body['data']);
    }
    throw Exception(_parseError(response.body));
  }

  Future<List<UserModel>> getEmployees() async {
    final response = await ApiService.get(ApiConstants.employees);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List data = body['data'];
      return data.map((json) => UserModel.fromJson(json)).toList();
    }
    throw Exception(_parseError(response.body));
  }

  Future<void> deleteUser(int id) async {
    final response = await ApiService.delete(ApiConstants.userDelete(id));
    if (response.statusCode != 200) {
      throw Exception(_parseError(response.body));
    }
  }

  Future<void> logout() async {
    await TokenStorage.clearToken();
  }

  Future<bool> isLoggedIn() async {
    final token = await ApiService.getToken();
    return token != null && token.isNotEmpty;
  }

  String _parseError(String responseBody) {
    try {
      final body = jsonDecode(responseBody);
      return body['error'] ?? 'Terjadi kesalahan';
    } catch (_) {
      return 'Terjadi kesalahan';
    }
  }
}
