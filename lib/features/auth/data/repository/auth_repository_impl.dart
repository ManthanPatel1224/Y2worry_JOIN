import '../../../../core/network/response/api_response.dart';
import '../../../../core/services/local_storage_service.dart';
import '../datasource/auth_remote_datasource.dart';
import '../models/login_response_model.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final LocalStorageService _localStorage;

  AuthRepositoryImpl(
      this._remoteDataSource,
      this._localStorage,
      );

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

    if (response.isSuccess && response.data != null) {
      await _localStorage.saveToken(
        response.data!.accessToken,
      );

      await _localStorage.saveUser(
        response.data!.user.toJson(),
      );
    }

    return response;
  }

  @override
  Future<void> logout() async {
    await _localStorage.logout();
  }
}