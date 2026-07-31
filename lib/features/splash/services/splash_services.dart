import '../../../core/services/local_storage_service.dart';
import '../../../routes/app_route.dart';

class SplashService {
  final LocalStorageService _localStorage;

  SplashService(this._localStorage);

  Future<String> getInitialRoute() async {
    // Keep the splash visible long enough for the animation.
    await Future.delayed(
      const Duration(seconds: 2),
    );

    /// First App Launch
    if (_localStorage.isFirstLaunch) {
      return AppRoutes.intro;
    }

    /// Existing Session
    if (_localStorage.hasSession) {
      return AppRoutes.main;
    }

    /// Login
    return AppRoutes.login;
  }
}