import '../../../core/services/local_storage_service.dart';
import '../../../routes/app_route.dart';

class SplashService {
  final LocalStorageService _localStorage;

  SplashService(this._localStorage);

  Future<String> getInitialRoute() async {
    await Future.delayed(const Duration(seconds: 2));

    /// First App Launch
    if (_localStorage.isFirstLaunch) {
      return AppRoutes.intro;
    }

    /// Already Logged In
    if (_localStorage.isLoggedIn) {
      return AppRoutes.main;
    }

    /// Default
    return AppRoutes.login;
  }
}
