import 'dart:io';

class AttachmentResult {
  const AttachmentResult({
    required this.file,
    required this.fileName,
    required this.mimeType,
    required this.extension,
    required this.fileSize,
    required this.type,
  });

  final File file;

  final String fileName;

  final String mimeType;

  final String extension;

  final int fileSize;

  /// image | document
  final String type;

  bool get isImage => type == "image";

  bool get isDocument => type == "document";
}