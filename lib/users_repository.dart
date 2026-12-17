import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'user.dart';

class UsersRepository {
  static const String _cacheKey = 'users_cache';
  static const String _url = 'https://jsonplaceholder.typicode.com/users';
  static const Duration _timeout = Duration(seconds: 8);

  final http.Client client;

  UsersRepository({http.Client? client}) : client = client ?? http.Client();

  Future<List<User>> fetchUsers() async {
    try {
      final response = await client.get(Uri.parse(_url)).timeout(_timeout);

      if (response.statusCode != 200) {
        throw HttpException('Помилка сервера: ${response.statusCode}');
      }

      final List<dynamic> data = jsonDecode(response.body);
      final users = data.map((e) => User.fromJson(e as Map<String, dynamic>)).toList();

      await _saveCache(response.body);
      return users;
    } catch (e) {
      // Спробувати показати кеш, якщо є
      final cached = await _loadFromCache();
      if (cached.isNotEmpty) {
        return cached;
      }
      // Якщо кешу немає — кидаємо зрозумілу помилку
      throw Exception('Не вдалося завантажити користувачів. Перевірте інтернет.\n($e)');
    }
  }

  Future<void> _saveCache(String body) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cacheKey, body);
  }

  Future<List<User>> _loadFromCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_cacheKey);
      if (cached == null || cached.isEmpty) return [];
      final List<dynamic> data = jsonDecode(cached);
      return data.map((e) => User.fromJson(e as Map<String, dynamic>)).toList();
    } catch (_) {
      return [];
    }
  }
}
