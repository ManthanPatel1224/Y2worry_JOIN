import 'package:flutter/material.dart';

import '../../../routes/app_route.dart';
import '../../auth/presentation/viewmodels/auth_viewModel.dart';
import '../services/splash_services.dart';

class SplashViewModel extends ChangeNotifier {
  final SplashService _service;

  SplashViewModel(this._service);

  Future<String> initializeApp(AuthViewModel auth) async {
    final route = await _service.getInitialRoute();

    if (route == AppRoutes.main) {
      final restored = await auth.restoreSession();

      if (!restored) {
        return AppRoutes.login;
      }
    }

    return route;
  }
}
