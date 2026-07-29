class ApiResponse<T> {
  final bool success;

  final String message;

  final T? data;

  const ApiResponse({required this.success, required this.message, this.data});

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json) fromJson,
  ) {
    return ApiResponse<T>(
      success: json["success"] ?? false,
      message: json["message"] ?? "",
      data: json["data"] != null ? fromJson(json["data"]) : null,
    );
  }

  /// ---------------------------------------
  /// Convenience Getters
  /// ---------------------------------------

  /// Returns true when the API call was successful.
  bool get isSuccess => success;

  /// Returns true when the API call failed.
  bool get isFailure => !success;

  /// Returns true if response contains data.
  bool get hasData => data != null;

  /// Returns true if response contains no data.
  bool get hasNoData => data == null;
}
