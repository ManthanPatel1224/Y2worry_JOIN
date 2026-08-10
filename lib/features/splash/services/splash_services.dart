import '../../../core/services/session_manager.dart';

class SplashService {
  SplashService(this._sessionManager);

  final SessionManager _sessionManager;

  Future<String> getInitialRoute() async {
    // Keep splash visible long enough for animation.
    await Future.delayed(const Duration(seconds: 2));

    return _sessionManager.getInitialRoute();
  }
}
