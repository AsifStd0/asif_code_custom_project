import 'dart:convert';

import 'package:asif_codes_custom/data/datasources/local/storage/base_local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UnifiedLocalStorageServiceImpl implements BaseLocalStorageService {
  static const String _userDataKey = 'user_data';
  static const String _tokenKey = 'auth_token';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _selectedRoleKey = 'selected_role';
  static const String _appLanguageKey = 'app_language';

  late SharedPreferences _prefs;

  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> clearAllData() async {
    await _prefs.clear();
  }

  Map<String, dynamic>? getUserData() {
    final jsonString = _prefs.getString(_userDataKey);
    if (jsonString != null) {
      try {
        return json.decode(jsonString);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  String? getUserRole() {
    return _prefs.getString(_selectedRoleKey);
  }

  bool isLoggedIn() {
    return _prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> logout() async {
    await _prefs.remove(_userDataKey);
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_isLoggedInKey);
    await _prefs.remove(_selectedRoleKey);
  }

  Future<void> saveToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }

  String? getToken() {
    return _prefs.getString(_tokenKey);
  }

  Future<void> saveSelectedRole(String role) async {
    await _prefs.setString(_selectedRoleKey, role);
  }

  String? getSelectedRole() {
    return _prefs.getString(_selectedRoleKey);
  }

  Future<void> saveAppLanguage(String languageCode) async {
    await _prefs.setString(_appLanguageKey, languageCode);
  }

  String getAppLanguage() {
    return _prefs.getString(_appLanguageKey) ?? 'en';
  }

  Future<void> saveString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    return _prefs.getString(key);
  }

  Future<void> saveBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    return _prefs.getBool(key);
  }

  Future<void> delete(String key) async {
    await _prefs.remove(key);
  }

  Future<void> clearAll() async {
    await _prefs.clear();
  }

  Future<bool> containsKey(String key) async {
    return _prefs.containsKey(key);
  }

  Future<Set<String>> getAllKeys() async {
    return _prefs.getKeys();
  }
}
