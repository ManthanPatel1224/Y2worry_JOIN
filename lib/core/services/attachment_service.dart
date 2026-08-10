import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

import '../models/attachment_result.dart';

class AttachmentService {
  AttachmentService();

  final ImagePicker _picker = ImagePicker();

  //==================================================
  // GALLERY
  //==================================================

  Future<AttachmentResult?> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image == null) return null;

    return _buildImage(File(image.path));
  }

  //==================================================
  // CAMERA
  //==================================================

  Future<AttachmentResult?> pickFromCamera() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (image == null) return null;

    return _buildImage(File(image.path));
  }

  //==================================================
  // DOCUMENT
  //==================================================

  Future<AttachmentResult?> pickDocument() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      withData: false,
      type: FileType.custom,
      allowedExtensions: [
        "pdf",
        "doc",
        "docx",
        "xls",
        "xlsx",
        "ppt",
        "pptx",
        "txt",
      ],
    );

    if (result == null) return null;

    final file = File(result.files.single.path!);

    return AttachmentResult(
      file: file,
      fileName: result.files.single.name,
      extension: result.files.single.extension ?? "",
      mimeType: lookupMimeType(file.path) ?? "application/octet-stream",
      fileSize: await file.length(),
      type: "document",
    );
  }

  //==================================================
  // PRIVATE
  //==================================================

  Future<AttachmentResult> _buildImage(File file) async {
    return AttachmentResult(
      file: file,
      fileName: file.path.split("/").last,
      extension: file.path.split(".").last,
      mimeType: lookupMimeType(file.path) ?? "image/jpeg",
      fileSize: await file.length(),
      type: "image",
    );
  }
}
