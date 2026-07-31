class NetworkConstants {
  NetworkConstants._();

  /// Timeouts

  static const Duration connectTimeout = Duration(seconds: 30);

  static const Duration receiveTimeout = Duration(seconds: 30);

  static const Duration sendTimeout = Duration(seconds: 30);

  /// Headers

  static const String contentType = 'Content-Type';

  static const String accept = 'Accept';

  static const String authorization = 'Authorization';

  static const String bearer = 'Bearer';

  static const String applicationJson = 'application/json';

  /// Default Headers

  static const Map<String, String> defaultHeaders = {
    contentType: applicationJson,
    accept: applicationJson,
  };
}