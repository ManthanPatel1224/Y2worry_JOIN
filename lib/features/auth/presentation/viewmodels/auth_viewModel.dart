import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/services/session_manager.dart';
import '../../data/models/user_model.dart';
import '../../data/repository/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel(this._repository);

  final AuthRepository _repository;

  late final SessionManager _sessionManager = getIt<SessionManager>();

  bool _isLoading = false;
  String? _error;
  UserModel? _user;

  bool get isLoading => _isLoading;

  String? get error => _error;

  UserModel? get user => _user;

  bool get hasSession => _sessionManager.hasSession;

  String? get token => _sessionManager.token;

  bool get isLoggedIn => hasSession && _user != null;

  Future<bool> login({required String email, required String password}) async {
    if (_isLoading) return false;

    _setLoading(true);
    _error = null;

    try {
      final response = await _repository.login(
        email: email,
        password: password,
        deviceName: "Y2Worry Professional",
      );

      if (response.isSuccess && response.hasData) {
        _user = response.data!.user;

        await _sessionManager.onLoginSuccess();

        notifyListeners();

        return true;
      }

      _user = null;
      _error = response.message;

      return false;
    } catch (e) {
      _user = null;
      _error = e.toString().replaceFirst('Exception: ', '');

      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    _user = null;
    _error = null;

    notifyListeners();
  }

  Future<bool> restoreSession() async {
    final restored = await _sessionManager.restoreSession();

    if (!restored) {
      _user = null;

      notifyListeners();

      return false;
    }

    _user = _repository.getCurrentUser();

    notifyListeners();

    return true;
  }

  Future<void> updateUser(UserModel user) async {
    _user = user;

    await _repository.saveUser(user);

    notifyListeners();
  }

  void clearError() {
    if (_error == null) return;

    _error = null;

    notifyListeners();
  }

  void _setLoading(bool value) {
    if (_isLoading == value) return;

    _isLoading = value;

    notifyListeners();
  }
}
