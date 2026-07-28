import 'package:flutter/material.dart';

import '../services/splash_services.dart';

class SplashViewModel extends ChangeNotifier {
  final SplashService _service;

  SplashViewModel(this._service);

  bool _isLoading = true;

  bool get isLoading => _isLoading;

  Future<String> initializeApp() async {
    _isLoading = true;
    notifyListeners();

    final route = await _service.getInitialRoute();

    _isLoading = false;
    notifyListeners();

    return route;
  }
}
