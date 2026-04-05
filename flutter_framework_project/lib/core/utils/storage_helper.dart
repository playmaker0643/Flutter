import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class StorageHelper {
  StorageHelper._();

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static SharedPreferences get _instance {
    if (_prefs == null) {
      throw Exception('StorageHelper not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // String Operations
  static Future<bool> setString(String key, String value) async {
    return await _instance.setString(key, value);
  }

  static String? getString(String key) {
    return _instance.getString(key);
  }

  // Int Operations
  static Future<bool> setInt(String key, int value) async {
    return await _instance.setInt(key, value);
  }

  static int? getInt(String key) {
    return _instance.getInt(key);
  }

  // Double Operations
  static Future<bool> setDouble(String key, double value) async {
    return await _instance.setDouble(key, value);
  }

  static double? getDouble(String key) {
    return _instance.getDouble(key);
  }

  // Bool Operations
  static Future<bool> setBool(String key, bool value) async {
    return await _instance.setBool(key, value);
  }

  static bool? getBool(String key) {
    return _instance.getBool(key);
  }

  static bool getBoolOrFalse(String key) {
    return _instance.getBool(key) ?? false;
  }

  static bool getBoolOrTrue(String key) {
    return _instance.getBool(key) ?? true;
  }

  // List Operations
  static Future<bool> setStringList(String key, List<String> value) async {
    return await _instance.setStringList(key, value);
  }

  static List<String>? getStringList(String key) {
    return _instance.getStringList(key);
  }

  // JSON Operations
  static Future<bool> setJson(String key, Map<String, dynamic> value) async {
    return await _instance.setString(key, jsonEncode(value));
  }

  static Map<String, dynamic>? getJson(String key) {
    final jsonString = _instance.getString(key);
    if (jsonString == null) return null;
    try {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  static Future<bool> setJsonList(String key, List<Map<String, dynamic>> value) async {
    return await _instance.setString(key, jsonEncode(value));
  }

  static List<Map<String, dynamic>>? getJsonList(String key) {
    final jsonString = _instance.getString(key);
    if (jsonString == null) return null;
    try {
      final list = jsonDecode(jsonString) as List<dynamic>;
      return list.map((e) => e as Map<String, dynamic>).toList();
    } catch (e) {
      return null;
    }
  }

  // Object Operations (using json_serializable)
  static Future<bool> setObject<T>(
    String key,
    T value,
    Map<String, dynamic> Function(T) toJson,
  ) async {
    return await _instance.setString(key, jsonEncode(toJson(value)));
  }

  static T? getObject<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final jsonString = _instance.getString(key);
    if (jsonString == null) return null;
    try {
      return fromJson(jsonDecode(jsonString) as Map<String, dynamic>);
    } catch (e) {
      return null;
    }
  }

  // Remove Operations
  static Future<bool> remove(String key) async {
    return await _instance.remove(key);
  }

  static Future<bool> removeMultiple(List<String> keys) async {
    var success = true;
    for (final key in keys) {
      final result = await _instance.remove(key);
      if (!result) success = false;
    }
    return success;
  }

  // Clear Operations
  static Future<bool> clear() async {
    return await _instance.clear();
  }

  // Check Operations
  static bool containsKey(String key) {
    return _instance.containsKey(key);
  }

  static Set<String> getKeys() {
    return _instance.getKeys();
  }

  // Get All Data
  static Map<String, dynamic> getAll() {
    final keys = _instance.getKeys();
    final data = <String, dynamic>{};
    for (final key in keys) {
      data[key] = _instance.get(key);
    }
    return data;
  }

  // Reload
  static Future<void> reload() async {
    await _instance.reload();
  }
}
