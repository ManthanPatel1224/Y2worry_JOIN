import '../../../core/storage/local_storage.dart';
import '../../../routes/app_route.dart';

class SplashService {
  Future<String> getInitialRoute() async {
    await Future.delayed(
      const Duration(seconds: 2),
    );

    final storage = LocalStorageService.instance;

    /// First App Launch
    if (storage.isFirstLaunch) {
      return AppRoutes.intro;
    }

    /// Already Logged In
    if (storage.isLoggedIn) {
      return AppRoutes.main;
    }

    /// Default
    return AppRoutes.login;
  }
}