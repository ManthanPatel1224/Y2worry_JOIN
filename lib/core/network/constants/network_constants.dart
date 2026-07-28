class NetworkConstants {
  NetworkConstants._();

  /// Timeout

  static const Duration connectTimeout = Duration(
    seconds: 30,
  );

  static const Duration receiveTimeout = Duration(
    seconds: 30,
  );

  /// Headers

  static const String contentType = "Content-Type";

  static const String accept = "Accept";

  static const String applicationJson =
      "application/json";

  static const String authorization =
      "Authorization";

  static const String bearer = "Bearer";
}