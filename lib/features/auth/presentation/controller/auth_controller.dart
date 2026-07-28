import 'package:flutter/material.dart';

import '../../data/models/user_model.dart';
import '../../data/repository/auth_repository.dart';
import '../../data/repository/auth_repository_impl.dart';

class AuthController extends ChangeNotifier {
  final AuthRepository _repository = AuthRepositoryImpl();

  bool _isLoading = false;
  String? _error;
  UserModel? _user;

  bool get isLoading => _isLoading;

  String? get error => _error;

  UserModel? get user => _user;

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _setLoading(true);

    _error = null;

    try {
      final response = await _repository.login(
        email: email,
        password: password,
      );

      _user = response.data?.user;

      return true;
    } catch (e) {
      _error = e.toString();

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

  void clearError() {
    _error = null;

    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;

    notifyListeners();
  }
}