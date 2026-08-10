import 'package:flutter/material.dart';

class AppointmentDocumentModel {
  const AppointmentDocumentModel({
    required this.id,
    required this.appointmentId,
    required this.uploadedBy,
    required this.originalName,
    required this.size,
    required this.mime,
    required this.downloadUrl,
    required this.previewUrl,
    required this.createdAt,
  });

  final int id;

  final int appointmentId;

  final int uploadedBy;

  /// Original uploaded file name.
  final String originalName;

  /// File size in bytes.
  final int size;

  /// MIME Type
  /// Examples:
  /// image/jpeg
  /// application/pdf
  /// application/msword
  final String mime;

  /// Secure download URL.
  final String downloadUrl;

  /// Secure preview URL.
  final String previewUrl;

  final DateTime? createdAt;

  factory AppointmentDocumentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentDocumentModel(
      id: json['id'] ?? 0,
      appointmentId: json['appointment_id'] ?? 0,
      uploadedBy: json['uploaded_by'] ?? 0,
      originalName: json['original_name'] ?? '',
      size: json['size'] ?? 0,
      mime: json['mime'] ?? '',
      downloadUrl: json['download_url'] ?? '',
      previewUrl: json['preview_url'] ?? '',
      createdAt: json['created_at'] == null
          ? null
          : DateTime.tryParse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'appointment_id': appointmentId,
      'uploaded_by': uploadedBy,
      'original_name': originalName,
      'size': size,
      'mime': mime,
      'download_url': downloadUrl,
      'preview_url': previewUrl,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  //==================================================
  // Convenience Getters
  //==================================================

  /// Display size
  ///
  /// Examples:
  /// 845 B
  /// 512 KB
  /// 1.25 MB
  /// 2.15 GB
  String get formattedSize {
    if (size <= 0) {
      return "0 B";
    }

    if (size < 1024) {
      return "$size B";
    }

    if (size < 1024 * 1024) {
      return "${(size / 1024).toStringAsFixed(0)} KB";
    }

    if (size < 1024 * 1024 * 1024) {
      return "${(size / (1024 * 1024)).toStringAsFixed(2)} MB";
    }

    return "${(size / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB";
  }

  bool get isImage => mime.startsWith("image/");

  bool get isPdf => mime.contains("pdf");

  bool get isWord =>
      mime.contains("word") ||
      mime.contains("document") ||
      mime.contains("msword");

  bool get isExcel =>
      mime.contains("sheet") ||
      mime.contains("excel") ||
      mime.contains("spreadsheet");

  bool get hasPreview => previewUrl.isNotEmpty;

  bool get hasDownload => downloadUrl.isNotEmpty;

  /// Image / PDF / Word / Excel / Document
  String get displayType {
    if (isImage) return "Image";

    if (isPdf) return "PDF";

    if (isWord) return "Word";

    if (isExcel) return "Excel";

    return "Document";
  }

  /// Icon used in UI
  IconData get icon {
    if (isImage) {
      return Icons.image_outlined;
    }

    if (isPdf) {
      return Icons.picture_as_pdf_outlined;
    }

    if (isWord) {
      return Icons.description_outlined;
    }

    if (isExcel) {
      return Icons.table_chart_outlined;
    }

    return Icons.insert_drive_file_outlined;
  }

  /// jpg / png / pdf / docx
  String get extension {
    final parts = originalName.split('.');

    if (parts.length <= 1) {
      return "";
    }

    return parts.last.toUpperCase();
  }

  /// File name without extension
  String get fileNameWithoutExtension {
    final index = originalName.lastIndexOf('.');

    if (index == -1) {
      return originalName;
    }

    return originalName.substring(0, index);
  }
}
