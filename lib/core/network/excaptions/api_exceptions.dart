import 'dart:io';

import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;

  ApiException(this.message);

  @override
  String toString() => message;

  factory ApiException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiException(
          "Connection timed out. Please try again.",
        );

      case DioExceptionType.sendTimeout:
        return ApiException(
          "Request timed out. Please try again.",
        );

      case DioExceptionType.receiveTimeout:
        return ApiException(
          "Server took too long to respond.",
        );

      case DioExceptionType.badCertificate:
        return ApiException(
          "Security certificate error.",
        );

      case DioExceptionType.cancel:
        return ApiException(
          "Request cancelled.",
        );

      case DioExceptionType.connectionError:
        return ApiException(
          "No internet connection.",
        );

      case DioExceptionType.badResponse:
        return _handleStatusCode(
          error.response?.statusCode,
          error.response?.data,
        );

      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return ApiException(
            "No internet connection.",
          );
        }

        return ApiException(
          "Something went wrong.",
        );
    }
  }

  static ApiException _handleStatusCode(
      int? statusCode,
      dynamic data,
      ) {
    switch (statusCode) {
      case 400:
        return ApiException(
          data?["message"] ?? "Bad request.",
        );

      case 401:
        return ApiException(
          data?["message"] ?? "Session expired.",
        );

      case 403:
        return ApiException(
          data?["message"] ?? "Access denied.",
        );

      case 404:
        return ApiException(
          data?["message"] ?? "Resource not found.",
        );

      case 422:
        return ApiException(
          data?["message"] ?? "Validation failed.",
        );

      case 500:
        return ApiException(
          "Internal server error.",
        );

      default:
        return ApiException(
          data?["message"] ?? "Something went wrong.",
        );
    }
  }
}