import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../di/injection.dart';
import '../../services/local_storage_service.dart';
import '../constants/network_constants.dart';

class DioInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.addAll(NetworkConstants.defaultHeaders);

    final token = getIt<LocalStorageService>().token;

    if (token != null && token.isNotEmpty) {
      options.headers[NetworkConstants.authorization] =
          '${NetworkConstants.bearer} $token';
    }

    if (kDebugMode) {
      debugPrint('➡️ ${options.method} ${options.uri}');
      debugPrint('Headers: ${options.headers}');
      debugPrint('Body: ${options.data}');
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('Success ${response.statusCode}');
      debugPrint(response.data.toString());
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('Error ${err.requestOptions.uri}');
      debugPrint(err.message);
    }

    if (err.response?.statusCode == 401) {
      // TODO: Clear session and navigate to login.
    }

    handler.next(err);
  }
}
