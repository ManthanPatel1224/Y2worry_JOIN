class DocumentResult {
  const DocumentResult({required this.success, this.message});

  final bool success;

  final String? message;

  factory DocumentResult.success() {
    return const DocumentResult(success: true);
  }

  factory DocumentResult.failure(String message) {
    return DocumentResult(success: false, message: message);
  }
}
