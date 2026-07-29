import '../../../../core/network/response/api_response.dart';
import '../models/login_response_model.dart';

abstract class AuthRepository {
  Future<ApiResponse<LoginResponseModel>> login({
    required String email,
    required String password,
    required String deviceName,
  });

  Future<void> logout();

}