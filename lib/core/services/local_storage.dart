// lib/core/services/local_storage_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Auth token management
  static Future<void> saveToken(String token) async {
    await _prefs.setString('auth_token', token);
  }

  static String? getToken() {
    return _prefs.getString('auth_token');
  }

  static Future<void> removeToken() async {
    await _prefs.remove('auth_token');
  }

  // User data
  static Future<void> saveUser(Map<String, dynamic> user) async {
    await _prefs.setString('user', _jsonEncode(user));
  }

  static Map<String, dynamic>? getUser() {
    final userJson = _prefs.getString('user');
    if (userJson != null) {
      return _jsonDecode(userJson);
    }
    return null;
  }

  static Future<void> removeUser() async {
    await _prefs.remove('user');
  }

  // Business ID
  static Future<void> saveBusinessId(String businessId) async {
    await _prefs.setString('business_id', businessId);
  }

  static String? getBusinessId() {
    return _prefs.getString('business_id');
  }

  // Theme preference
  static Future<void> saveDarkMode(bool isDark) async {
    await _prefs.setBool('dark_mode', isDark);
  }

  static bool? getDarkMode() {
    return _prefs.getBool('dark_mode');
  }

  // Language preference
  static Future<void> saveLanguage(String language) async {
    await _prefs.setString('language', language);
  }

  static String getLanguage() {
    return _prefs.getString('language') ?? 'en';
  }

  // General key-value
  static Future<void> saveValue(String key, dynamic value) async {
    if (value is String) {
      await _prefs.setString(key, value);
    } else if (value is int) {
      await _prefs.setInt(key, value);
    } else if (value is double) {
      await _prefs.setDouble(key, value);
    } else if (value is bool) {
      await _prefs.setBool(key, value);
    }
  }

  static dynamic getValue(String key) {
    return _prefs.get(key);
  }

  static Future<void> removeValue(String key) async {
    await _prefs.remove(key);
  }

  // Clear all data
  static Future<void> clearAll() async {
    await _prefs.clear();
  }

  // Helper methods
  static String _jsonEncode(Map<String, dynamic> data) {
    return data.toString();
  }

  static Map<String, dynamic> _jsonDecode(String json) {
    // In production, use json package
    return {};
  }
}
