class AppException implements Exception {
  final String message;
  final String? prefix;

  AppException(this.message, [this.prefix]);

  @override
  String toString() {
    return "${prefix ?? ''}$message";
  }
}

class NetworkException extends AppException {
  NetworkException(String message) : super(message, "Network Error: ");
}

class ServerException extends AppException {
  ServerException(String message) : super(message, "Server Error: ");
}

class CacheException extends AppException {
  CacheException(String message) : super(message, "Cache Error: ");
}
