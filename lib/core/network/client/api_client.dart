import 'package:dio/dio.dart';

import '../constants/api_constants.dart';
import '../constants/network_constants.dart';
import '../interceptor/dio_interceptor.dart';

class ApiClient {
  final Dio dio;

  ApiClient() : dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: NetworkConstants.connectTimeout,
      receiveTimeout: NetworkConstants.receiveTimeout,
      headers: {
        NetworkConstants.accept: NetworkConstants.applicationJson,
        NetworkConstants.contentType:
        NetworkConstants.applicationJson,
      },
    ),
  ) {
    dio.interceptors.add(DioInterceptor());
  }
}