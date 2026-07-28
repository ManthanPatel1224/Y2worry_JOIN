import '../../../../core/network/response/api_resposne.dart';
import '../models/login_response_model.dart';

abstract class AuthRepository {
  Future<ApiResponse<LoginResponseModel>> login({
    required String email,
    required String password,
  });
}