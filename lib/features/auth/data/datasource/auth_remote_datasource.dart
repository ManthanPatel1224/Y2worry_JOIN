import 'package:dio/dio.dart';

import '../../../../core/constants/api_paths.dart';
import '../../../../core/network/client/api_client.dart';
import '../../../../core/network/excaptions/api_exceptions.dart';
import '../../../../core/network/response/api_response.dart';
import '../models/login_response_model.dart';

class AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSource(this.apiClient);

  Future<ApiResponse<LoginResponseModel>> login({
    required String email,
    required String password,
    required String deviceName,
  }) async {
    try {
      final response = await apiClient.dio.post(
        ApiConstants.login,
          data: {
            "email": email,
            "password": password,
            "device_name": deviceName,
          },
      );

      return ApiResponse<LoginResponseModel>.fromJson(
        response.data,
        (json) => LoginResponseModel.fromJson(json),
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      throw ApiException("Something went wrong.");
    }
  }
}
