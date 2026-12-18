import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'user.dart';

class UsersRepository {
  final http.Client client;

  static const String _cacheKey = 'cached_users';
  static const String _usersUrl =
      'https://jsonplaceholder.typicode.com/users';

  UsersRepository({required this.client});

  Future<List<User>> getUsers() async {
    try {
      final response = await client
          .get(Uri.parse(_usersUrl))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode != 200) {
        throw HttpException(
          'Помилка сервера. HTTP ${response.statusCode}',
        );
      }

      final decoded = jsonDecode(response.body);

      if (decoded is! List) {
        throw const FormatException(
          'Сервер повернув некоректний формат списку користувачів.',
        );
      }

      final users = decoded.map((item) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException(
            'Некоректний формат даних користувача.',
          );
        }

        return User.fromJson(item);
      }).toList();

      await _saveCache(response.body);

      return users;
    } catch (error) {
      final cachedUsers = await _loadCache();

      if (cachedUsers != null) {
        return cachedUsers;
      }

      rethrow;
    }
  }

  Future<void> _saveCache(String json) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cacheKey, json);
  }

  Future<List<User>?> _loadCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedJson = prefs.getString(_cacheKey);

      if (cachedJson == null || cachedJson.isEmpty) {
        return null;
      }

      final decoded = jsonDecode(cachedJson);

      if (decoded is! List) return null;

      return decoded
          .whereType<Map<String, dynamic>>()
          .map(User.fromJson)
          .toList();
    } catch (_) {
      return null;
    }
  }
}
