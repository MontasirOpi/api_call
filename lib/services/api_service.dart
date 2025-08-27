import 'dart:convert';

import 'package:api_call/model/user_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json; charset=UTF-8',
  };

  static dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception('Error: ${response.statusCode}');
    }
  }

  // GET - Fetch all users
  static Future<List<User>> getUsers() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users'),
        headers: defaultHeaders,
      );
      final List<dynamic> data = _handleResponse(response);
      return data.map((json) => User.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load users: $e');
    }
  }

  // GET - Fetch single user by ID
  static Future<User> getUser(int id) async {
    try {
      final response = await http.get(
        Uri.parse('baseUrl/users/$id'),
        headers: defaultHeaders,
      );
      final data = _handleResponse(response);
      return User.fromJson(data);
    } catch (e) {
      throw Exception('Failed to load user: $e');
    }
  }

  // POST - Create a new user
  static Future<User> createUser(User user) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/users'),
        headers: defaultHeaders,
        body: json.encode(user.toJson()),
      );
      final data = _handleResponse(response);
      return User.fromJson(data);
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  // PUT - Update entire user
  static Future<User> updateUser(int id, User user) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/users/$id'),
        headers: defaultHeaders,
        body: json.encode(user.toJson()),
      );
      final data = _handleResponse(response);
      return User.fromJson(data);
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  // PATCH - Update partial user
  static Future<User> patchUser(int id, Map<String, dynamic> updates) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/users/$id'),
        headers: defaultHeaders,
        body: json.encode(updates),
      );
      final data = _handleResponse(response);
      return User.fromJson(data);
    } catch (e) {
      throw Exception('Failed to patch user: $e');
    }
  }

  // DELETE - Remove user
  static Future<void> deleteUser(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/users/$id'),
        headers: defaultHeaders,
      );
      _handleResponse(response);
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }
}
