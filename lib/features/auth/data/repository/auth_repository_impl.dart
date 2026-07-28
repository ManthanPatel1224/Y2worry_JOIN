import '../../../../core/network/response/api_resposne.dart';
import '../../../../core/services/local_storage_service.dart';
import '../datasource/auth_remote_datasource.dart';
import '../models/login_response_model.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final LocalStorageService _localStorage;

  AuthRepositoryImpl(this._remoteDataSource, this._localStorage);

  Future<ApiResponse<LoginResponseModel>> login({
    required String email,
    required String password,
  }) async {
    final response = await _remoteDataSource.login(
      email: email,
      password: password,
    );

    await _localStorage.saveToken(response.data!.accessToken);

    await _localStorage.saveUser(response.data!.user.toJson());

    return response;
  }
}
