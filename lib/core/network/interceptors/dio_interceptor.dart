import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../di/injection.dart';
import '../../services/session_manager.dart';
import '../constants/network_constants.dart';

class DioInterceptor extends Interceptor {
  DioInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.addAll(NetworkConstants.defaultHeaders);

    final token = getIt<SessionManager>().token;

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
      debugPrint('✅ ${response.statusCode}');
      debugPrint(response.data.toString());
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (kDebugMode) {
      debugPrint('❌ ${err.requestOptions.uri}');
      debugPrint(err.message);
    }

    if (err.response?.statusCode == 401) {
      await getIt<SessionManager>().handleSessionExpired();

      handler.reject(err);

      return;
    }

    handler.next(err);
  }
}
