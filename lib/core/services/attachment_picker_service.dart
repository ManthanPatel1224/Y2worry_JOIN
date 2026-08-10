import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class AttachmentPickerService {
  AttachmentPickerService();

  final ImagePicker _picker = ImagePicker();

  //==================================================
  // GALLERY
  //==================================================

  Future<File?> pickGalleryImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image == null) return null;

    return File(image.path);
  }

  //==================================================
  // CAMERA
  //==================================================

  Future<File?> pickCameraImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (image == null) return null;

    return File(image.path);
  }

  //==================================================
  // DOCUMENT
  //==================================================

  Future<File?> pickDocument() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: const [
        'pdf',
        'doc',
        'docx',
        'xls',
        'xlsx',
        'ppt',
        'pptx',
        'txt',
      ],
    );

    if (result == null) return null;

    final path = result.files.single.path;

    if (path == null) return null;

    return File(path);
  }
}