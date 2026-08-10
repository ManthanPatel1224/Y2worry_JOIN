import 'dart:io';

import 'package:dio/dio.dart';

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;

  factory ApiException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(
          'Connection timed out. Please try again.',
        );

      case DioExceptionType.sendTimeout:
        return const ApiException(
          'Request timed out. Please try again.',
        );

      case DioExceptionType.receiveTimeout:
        return const ApiException(
          'Server took too long to respond.',
        );

      case DioExceptionType.transformTimeout:
        return const ApiException(
          'Data processing timed out. Please try again.',
        );

      case DioExceptionType.badCertificate:
        return const ApiException(
          'Security certificate error.',
        );

      case DioExceptionType.cancel:
        return const ApiException(
          'Request cancelled.',
        );

      case DioExceptionType.connectionError:
        return const ApiException(
          'No internet connection.',
        );

      case DioExceptionType.badResponse:
        return _handleStatusCode(
          error.response?.statusCode,
          error.response?.data,
        );

      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return const ApiException(
            'No internet connection.',
          );
        }

        return const ApiException(
          'Something went wrong. Please try again.',
        );
    }
  }

  static ApiException _handleStatusCode(int? statusCode, dynamic data) {
    final message = _extractMessage(data);

    switch (statusCode) {
      case 400:
        return ApiException(message ?? 'Bad request.');

      case 401:
        return ApiException(message ?? 'Session expired. Please login again.');

      case 403:
        return ApiException(message ?? 'Access denied.');

      case 404:
        return ApiException(message ?? 'Resource not found.');

      case 409:
        return ApiException(message ?? 'Resource already exists.');

      case 422:
        return ApiException(message ?? 'Validation failed.');

      case 500:
        return ApiException(message ?? 'Internal server error.');

      case 503:
        return ApiException(message ?? 'Service temporarily unavailable.');

      default:
        return ApiException(message ?? 'Something went wrong.');
    }
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'];

      if (message is String && message.isNotEmpty) {
        return message;
      }
    }

    return null;
  }
}
