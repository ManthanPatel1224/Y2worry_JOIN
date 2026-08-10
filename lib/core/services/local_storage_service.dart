import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/models/user_model.dart';

class LocalStorageService {
  late final SharedPreferences _prefs;

  /// Storage Keys
  static const String tokenKey = 'access_token';
  static const String userKey = 'user';
  static const String firstLaunchKey = 'first_launch';
  static const String themeKey = 'theme';
  static const String languageKey = 'language';

  /// Initialize SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  //==================================================
  // TOKEN
  //==================================================

  Future<void> saveToken(String token) async {
    await _prefs.setString(tokenKey, token);
  }

  String? get token => _prefs.getString(tokenKey);

  bool get hasToken {
    final value = token;
    return value != null && value.isNotEmpty;
  }

  Future<void> removeToken() async {
    await _prefs.remove(tokenKey);
  }

  //==================================================
  // USER
  //==================================================

  Future<void> saveUser(Map<String, dynamic> user) async {
    await _prefs.setString(userKey, jsonEncode(user));
  }

  UserModel? get currentUser {
    final data = _prefs.getString(userKey);

    if (data == null) return null;

    return UserModel.fromJson(jsonDecode(data) as Map<String, dynamic>);
  }

  bool get hasUser => currentUser != null;

  Future<void> removeUser() async {
    await _prefs.remove(userKey);
  }

  //==================================================
  // SESSION
  //==================================================

  bool get hasSession => hasToken && hasUser;

  /// Clears only authentication related data.
  Future<void> clearSession() async {
    await Future.wait([removeToken(), removeUser()]);
  }

  //==================================================
  // FIRST LAUNCH
  //==================================================

  bool get isFirstLaunch => _prefs.getBool(firstLaunchKey) ?? true;

  Future<void> setFirstLaunch(bool value) async {
    await _prefs.setBool(firstLaunchKey, value);
  }

  //==================================================
  // THEME
  //==================================================

  Future<void> saveTheme(bool isDark) async {
    await _prefs.setBool(themeKey, isDark);
  }

  bool get isDarkMode => _prefs.getBool(themeKey) ?? false;

  //==================================================
  // LANGUAGE
  //==================================================

  Future<void> saveLanguage(String code) async {
    await _prefs.setString(languageKey, code);
  }

  String get language => _prefs.getString(languageKey) ?? 'en';

  //==================================================
  // CLEAR STORAGE
  //==================================================

  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
