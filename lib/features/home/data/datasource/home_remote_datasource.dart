import 'package:dio/dio.dart';

import '../../../../core/constants/api_paths.dart';

import '../../../../core/network/client/api_client.dart';

import '../../../../core/network/excaptions/api_exceptions.dart';

import '../../../../core/network/response/api_response.dart';
import '../models/dashboard_model.dart';

class HomeRemoteDatasource {
  HomeRemoteDatasource(this._apiClient);

  final ApiClient _apiClient;

  Future<DashboardModel> getDashboard() async {
    try {
      final Response response = await _apiClient.dio.get(
        ApiConstants.dashboard,
      );

      final apiResponse = ApiResponse<DashboardModel>.fromJson(
        response.data,
            (json) => DashboardModel.fromJson(json),
      );

      if (!apiResponse.hasData) {
        throw ApiException(apiResponse.message);
      }

      return apiResponse.data!;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      throw ApiException(e.toString());
    }
  }
}