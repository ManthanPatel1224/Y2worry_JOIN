import '../../../routes/app_route.dart';
import '../services/local_storage_service.dart';
import '../services/navigation_service.dart';
import 'app_reset_service.dart';

class SessionManager {
  SessionManager(this._localStorage, this._appResetService);

  final LocalStorageService _localStorage;
  final AppResetService _appResetService;

  bool _isHandlingSession = false;

  //==================================================
  // SESSION STATE
  //==================================================

  bool get hasSession => _localStorage.hasSession;

  String? get token => _localStorage.token;

  bool get isFirstLaunch => _localStorage.isFirstLaunch;

  //==================================================
  // STARTUP
  //==================================================

  Future<String> getInitialRoute() async {
    if (isFirstLaunch) {
      return AppRoutes.intro;
    }

    if (await restoreSession()) {
      return AppRoutes.main;
    }

    return AppRoutes.login;
  }

  Future<bool> restoreSession() async {
    return hasSession;
  }

  //==================================================
  // LOGIN
  //==================================================

  Future<void> onLoginSuccess() async {
    _isHandlingSession = false;

    await _appResetService.resetSession();
  }

  //==================================================
  // LOGOUT
  //==================================================

  Future<void> logout() async {
    if (_isHandlingSession) return;

    _isHandlingSession = true;

    try {
      await _localStorage.clearSession();

      await _appResetService.resetSession();

      await NavigationService.pushNamedAndRemoveUntil(AppRoutes.login);
    } finally {
      _isHandlingSession = false;
    }
  }

  Future<void> handleSessionExpired() async {
    await logout();
  }
}
