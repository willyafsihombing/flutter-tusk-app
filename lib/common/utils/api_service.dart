import 'dart:convert';
import 'package:flutter_task_app/common/utils/token_storage.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<String?> getToken() => TokenStorage.getToken();

  static Future<Map<String, String>> _headers({bool withAuth = true}) async {
    final headers = {'Content-Type': 'application/json'};
    if (withAuth) {
      final token = await TokenStorage.getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }

  static Future<http.Response> get(String url) async {
    return http.get(Uri.parse(url), headers: await _headers());
  }

  static Future<http.Response> post(
    String url,
    Map<String, dynamic> body, {
    bool withAuth = true,
  }) async {
    return http.post(
      Uri.parse(url),
      headers: await _headers(),
      body: jsonEncode(body),
    );
  }

  static Future<http.Response> patch(
    String url,
    Map<String, dynamic> body,
  ) async {
    return http.patch(
      Uri.parse(url),
      headers: await _headers(),
      body: jsonEncode(body),
    );
  }

  static Future<http.Response> delete(String url) async {
    return http.delete(Uri.parse(url), headers: await _headers());
  }
}
