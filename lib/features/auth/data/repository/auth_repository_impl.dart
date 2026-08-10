import '../../../../core/network/response/api_response.dart';
import '../../../../core/services/local_storage_service.dart';
import '../datasource/auth_remote_datasource.dart';
import '../models/login_response_model.dart';
import '../models/user_model.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDataSource, this._localStorage);

  final AuthRemoteDataSource _remoteDataSource;
  final LocalStorageService _localStorage;

  @override
  Future<ApiResponse<LoginResponseModel>> login({
    required String email,
    required String password,
    required String deviceName,
  }) async {
    final response = await _remoteDataSource.login(
      email: email,
      password: password,
      deviceName: deviceName,
    );

    if (response.isSuccess && response.hasData) {
      await _localStorage.saveToken(response.data!.accessToken);

      await _localStorage.saveUser(response.data!.user.toJson());
    }

    return response;
  }

  @override
  UserModel? getCurrentUser() {
    return _localStorage.currentUser;
  }

  @override
  String? getToken() {
    return _localStorage.token;
  }

  @override
  bool get hasSession {
    return _localStorage.hasSession;
  }

  @override
  Future<void> saveUser(UserModel user) async {
    await _localStorage.saveUser(user.toJson());
  }

  @override
  Future<void> clearSession() async {
    await _localStorage.clearSession();
  }

  @override
  Future<void> logout() async {
    await clearSession();
  }
}
