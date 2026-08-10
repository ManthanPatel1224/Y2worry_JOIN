import 'package:dio/dio.dart';

import '../../../../core/constants/api_paths.dart';
import '../../../../core/network/client/api_client.dart';
import '../../../../core/network/excaptions/api_exceptions.dart';
import '../../../../core/network/response/api_response.dart';
import '../models/appointment_page_model.dart';

class AppointmentRemoteDataSource {
  AppointmentRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<AppointmentPageModel> getAppointments() async {
    try {
      final Response response = await _apiClient.dio.get(
        ApiConstants.appointments,
      );

      final apiResponse = ApiResponse<AppointmentPageModel>.fromJson(
        response.data,
        (json) {
          return AppointmentPageModel.fromJson(json as Map<String, dynamic>);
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

      throw const ApiException("Something went wrong.");
    }
  }

  Future<void> confirmAppointment({required int appointmentId}) async {
    try {
      final response = await _apiClient.dio.post(
        "${ApiConstants.appointmentAction}/$appointmentId/confirm",
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.isSuccess) {
        throw ApiException(apiResponse.message);
      }
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;

      throw const ApiException("Unable to confirm appointment.");
    }
  }

  Future<void> rejectAppointment({required int appointmentId}) async {
    try {
      final response = await _apiClient.dio.post(
        "${ApiConstants.appointmentAction}/$appointmentId/reject",
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.isSuccess) {
        throw ApiException(apiResponse.message);
      }
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;

      throw const ApiException("Unable to reject appointment.");
    }
  }

  Future<void> startAppointment({required int appointmentId}) async {
    try {
      final response = await _apiClient.dio.post(
        "${ApiConstants.appointmentAction}/$appointmentId/start",
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.isSuccess) {
        throw ApiException(apiResponse.message);
      }
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;

      throw const ApiException("Unable to start appointment.");
    }
  }

  Future<void> completeAppointment({required int appointmentId}) async {
    try {
      final response = await _apiClient.dio.post(
        "${ApiConstants.appointmentAction}/$appointmentId/complete",
      );

      final apiResponse = ApiResponse.fromJson(response.data, (json) => json);

      if (!apiResponse.isSuccess) {
        throw ApiException(apiResponse.message);
      }
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;

      throw const ApiException("Unable to complete appointment.");
    }
  }
}
