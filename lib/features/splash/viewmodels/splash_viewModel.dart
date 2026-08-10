import 'package:flutter/material.dart';

import '../services/splash_services.dart';

class SplashViewModel extends ChangeNotifier {
  SplashViewModel(this._service);

  final SplashService _service;

  Future<String> initializeApp() async {
    return _service.getInitialRoute();
  }
}
