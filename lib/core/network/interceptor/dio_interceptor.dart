import 'package:dio/dio.dart';

import '../../storage/local_storage.dart';
import '../constants/network_constants.dart';

class DioInterceptor extends Interceptor {

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {

    /// Headers
    options.headers.addAll({
      NetworkConstants.accept:
      NetworkConstants.applicationJson,

      NetworkConstants.contentType:
      NetworkConstants.applicationJson,
    });

    /// Token
    final token = LocalStorageService.instance.token;

    if (token != null && token.isNotEmpty) {
      options.headers[NetworkConstants.authorization] =
      "${NetworkConstants.bearer} $token";
    }

    print("");
    print("============= API REQUEST =============");
    print("METHOD : ${options.method}");
    print("URL    : ${options.baseUrl}${options.path}");
    print("HEADER : ${options.headers}");
    print("BODY   : ${options.data}");
    print("=======================================");
    print("");

    super.onRequest(options, handler);
  }

  @override
  void onResponse(
      Response response,
      ResponseInterceptorHandler handler,
      ) {

    print("");
    print("============= API RESPONSE ============");
    print("STATUS : ${response.statusCode}");
    print("URL    : ${response.requestOptions.path}");
    print("DATA   : ${response.data}");
    print("=======================================");
    print("");

    super.onResponse(response, handler);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {

    print("");
    print("============== API ERROR ==============");
    print("TYPE   : ${err.type}");
    print("STATUS : ${err.response?.statusCode}");
    print("URL    : ${err.requestOptions.path}");
    print("ERROR  : ${err.response?.data}");
    print("=======================================");
    print("");

    super.onError(err, handler);
  }
}