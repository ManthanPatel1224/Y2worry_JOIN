import '../../../../core/network/response/api_resposne.dart';
import '../../../../core/storage/local_storage.dart';
import '../datasource/auth_remote_datasource.dart';
import '../models/login_response_model.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource =
  AuthRemoteDataSource();

  @override
  Future<ApiResponse<LoginResponseModel>> login({
    required String email,
    required String password,
  }) async {
    final response = await _remoteDataSource.login(
      email: email,
      password: password,
    );

    /// Save Token
    await LocalStorageService.instance.saveToken(
      response.data!.accessToken,
    );

    /// Save User
    await LocalStorageService.instance.saveUser(
      response.data!.user.toJson(),
    );

    return response;
  }
}