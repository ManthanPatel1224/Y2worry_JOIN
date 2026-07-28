import 'package:flutter/material.dart';

import '../services/local_storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  final LocalStorageService _localStorage;

  ThemeProvider(this._localStorage) {
    _isDarkMode = _localStorage.isDarkMode;
  }

  late bool _isDarkMode;

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  Future<void> toggleTheme(bool value) async {
    if (_isDarkMode == value) return;

    _isDarkMode = value;

    await _localStorage.saveTheme(value);

    notifyListeners();
  }
}
