import 'package:dio/dio.dart';

import '../../../../core/constants/api_paths.dart';
import '../../../../core/network/client/api_client.dart';
import '../../../../core/network/excaptions/api_exceptions.dart';
import '../../../../core/network/response/api_response.dart';
import '../models/availability_model.dart';
import '../models/create_availability_request.dart';

class AvailabilityRemoteDataSource {
  AvailabilityRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  // ==================================================
  // GET Availabilities
  // ==================================================

  Future<List<AvailabilityModel>> getAvailabilities() async {
    try {
      final Response response = await _apiClient.dio.get(
        ApiConstants.availabilities,
      );

      final apiResponse =
      ApiResponse<List<AvailabilityModel>>.fromJson(
        response.data,
            (json) {
          final data = json as List<dynamic>;

          return data
              .map(
                (item) => AvailabilityModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
              .toList();
        },
      );

      if (!apiResponse.hasData) {
        throw ApiException(apiResponse.message);
      }

      return apiResponse.data!;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;

      throw const ApiException(
        'Unable to fetch availabilities.',
      );
    }
  }

  // ==================================================
  // POST Create Availability
  // ==================================================

  Future<void> createAvailability({
    required CreateAvailabilityRequest request,
  }) async {
    try {
      final Response response = await _apiClient.dio.post(
        ApiConstants.availabilities,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
            (json) => json,
      );

      if (!apiResponse.isSuccess) {
        throw ApiException(apiResponse.message);
      }
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;

      throw const ApiException(
        'Unable to create availability.',
      );
    }
  }
}