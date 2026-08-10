import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:open_filex/open_filex.dart';

import '../../../features/appointment/data/models/appointment_document_model.dart';
import 'document_result.dart';
import 'file_downloader.dart';

class DocumentService {
  const DocumentService._();

  static Future<DocumentResult> preview(
    AppointmentDocumentModel document,
  ) async {
    try {
      if (!document.hasPreview) {
        return DocumentResult.failure("Preview is not available.");
      }

      final file = await FileDownloader.download(
        url: document.previewUrl,
        fileName: document.originalName,
      );

      debugPrint("=========== FILE ===========");
      debugPrint(file.path);
      debugPrint("Exists: ${await file.exists()}");
      debugPrint("Length: ${await file.length()}");

      final result = await OpenFilex.open(file.path);

      debugPrint("=========== OPEN FILE ===========");
      debugPrint("Type: ${result.type}");
      debugPrint("Message: ${result.message}");

      if (result.type == ResultType.done) {
        return DocumentResult.success();
      }

      return DocumentResult.failure(result.message);
    } on DioException catch (e) {
      debugPrint("=========== DIO ERROR ===========");
      debugPrint(e.toString());

      return DocumentResult.failure(e.toString());
    } catch (e, s) {
      debugPrint("=========== ERROR ===========");
      debugPrint(e.toString());
      debugPrint(s.toString());

      return DocumentResult.failure(e.toString());
    }
  }

  static Future<DocumentResult> download(
    AppointmentDocumentModel document,
  ) async {
    return preview(document);
  }
}
