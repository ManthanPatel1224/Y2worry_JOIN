import 'package:dio/dio.dart';

import '../../../../core/network/client/api_client.dart';
import '../../../../core/network/constants/api_constants.dart';
import '../../../../core/network/excaptions/api_exceptions.dart';
import '../../../../core/network/response/api_resposne.dart';
import '../models/login_response_model.dart';

class AuthRemoteDataSource {
  Future<ApiResponse<LoginResponseModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final Response response = await ApiClient.instance.post(
        ApiConstants.login,
        data: {
          "email": email,
          "password": password,
        },
      );

      return ApiResponse<LoginResponseModel>.fromJson(
        response.data,
            (json) => LoginResponseModel.fromJson(json),
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (_) {
      throw ApiException(
        "Something went wrong.",
      );
    }
  }
}