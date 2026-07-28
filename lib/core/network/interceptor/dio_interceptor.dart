import 'package:dio/dio.dart';

import '../../di/injection.dart';
import '../../services/local_storage_service.dart';
import '../constants/network_constants.dart';

class DioInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    /// Headers
    options.headers.addAll({
      NetworkConstants.accept: NetworkConstants.applicationJson,
      NetworkConstants.contentType: NetworkConstants.applicationJson,
    });

    /// Token
    final token = getIt<LocalStorageService>().token;

    if (token != null && token.isNotEmpty) {
      options.headers[NetworkConstants.authorization] =
          "${NetworkConstants.bearer} $token";
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    super.onError(err, handler);
  }
}
