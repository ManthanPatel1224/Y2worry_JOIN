import 'package:flutter/material.dart';

import '../../data/models/user_model.dart';
import '../../data/repository/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _repository;

  AuthViewModel(this._repository);

  bool _isLoading = false;
  String? _error;
  UserModel? _user;

  bool get isLoading => _isLoading;

  String? get error => _error;

  UserModel? get user => _user;

  bool get isLoggedIn => _user != null;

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
    await _repository.logout();

    _user = null;
    _error = null;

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
