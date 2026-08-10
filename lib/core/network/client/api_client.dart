import 'package:dio/dio.dart';

import '../../constants/api_paths.dart';
import '../constants/network_constants.dart';
import '../interceptors/dio_interceptor.dart';

class ApiClient {
  ApiClient()
    : dio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: NetworkConstants.connectTimeout,
          receiveTimeout: NetworkConstants.receiveTimeout,
          sendTimeout: NetworkConstants.sendTimeout,
          responseType: ResponseType.json,
          headers: NetworkConstants.defaultHeaders,
          validateStatus: (status) {
            return status != null && status >= 200 && status < 300;
          },
        ),
      ) {
    dio.interceptors.add(DioInterceptor());
  }

  final Dio dio;
}
