import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  LocalStorageService._();

  static final LocalStorageService instance =
  LocalStorageService._();

  late SharedPreferences _prefs;

  /// Keys
  static const String _tokenKey = "access_token";
  static const String _userKey = "user";
  static const String _firstLaunchKey = "first_launch";
  static const String _themeKey = "theme";
  static const String _languageKey = "language";

  /// Initialize SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  //==========================
  // FIRST LAUNCH
  //==========================

  bool get isFirstLaunch {
    return _prefs.getBool(_firstLaunchKey) ?? true;
  }

  Future<void> setFirstLaunch(bool value) async {
    await _prefs.setBool(_firstLaunchKey, value);
  }

  //==========================
  // TOKEN
  //==========================

  Future<void> saveToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }

  String? get token {
    return _prefs.getString(_tokenKey);
  }

  bool get isLoggedIn {
    final token = _prefs.getString(_tokenKey);

    return token != null && token.isNotEmpty;
  }

  Future<void> removeToken() async {
    await _prefs.remove(_tokenKey);
  }

  //==========================
  // USER
  //==========================

  Future<void> saveUser(Map<String, dynamic> user) async {
    await _prefs.setString(
      _userKey,
      jsonEncode(user),
    );
  }

  Map<String, dynamic>? get user {
    final data = _prefs.getString(_userKey);

    if (data == null) return null;

    return jsonDecode(data);
  }

  Future<void> removeUser() async {
    await _prefs.remove(_userKey);
  }

  //==========================
  // THEME
  //==========================

  Future<void> saveTheme(bool isDark) async {
    await _prefs.setBool(
      _themeKey,
      isDark,
    );
  }

  bool get isDarkMode {
    return _prefs.getBool(_themeKey) ?? false;
  }

  //==========================
  // LANGUAGE
  //==========================

  Future<void> saveLanguage(String code) async {
    await _prefs.setString(
      _languageKey,
      code,
    );
  }

  String get language {
    return _prefs.getString(_languageKey) ?? "en";
  }

  //==========================
  // CLEAR ALL
  //==========================

  Future<void> logout() async {
    await removeToken();
    await removeUser();
  }

  Future<void> clearAll() async {
    await _prefs.clear();
  }
}