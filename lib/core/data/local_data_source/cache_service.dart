import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class CacheService {
  static Future<void> initialize() async {
    instance = await SharedPreferences.getInstance();
  }

  static late SharedPreferences instance;

  static Future<void> saveString(String key, String value) async {
    await instance.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    return instance.getString(key);
  }

  static Future<void> saveInt(String key, int value) async {
    await instance.setInt(key, value);
  }

  static Future<int?> getInt(String key) async {
    return instance.getInt(key);
  }

  static Future<void> saveObject<T>(String key, T object) async {
    String jsonString = jsonEncode(object);
    await instance.setString(key, jsonString);
  }

  static Future<T?> getObject<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    String? jsonString = instance.getString(key);
    if (jsonString != null) {
      Map<String, dynamic> jsonMap = jsonDecode(jsonString);
      return fromJson(jsonMap);
    }
    return null;
  }

  static Future<void> saveBool(String key, bool value) async {
    await instance.setBool(key, value);
  }

  static Future<bool> getBool(String key, {bool defaultIfNull = true}) async {
    bool? value = instance.getBool(key);
    return value ?? defaultIfNull;
  }
}
