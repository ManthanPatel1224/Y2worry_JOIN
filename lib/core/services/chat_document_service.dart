import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:open_filex/open_filex.dart';

import '../../features/chat/data/models/chat_message_model.dart';
import 'document_result.dart';
import 'file_downloader.dart';

class ChatDocumentService {
  const ChatDocumentService._();

  static Future<DocumentResult> open(ChatMessageModel message) async {
    try {
      final attachment = message.attachment;

      if (attachment == null || attachment.isEmpty) {
        return DocumentResult.failure("Attachment not found.");
      }

      final file = await FileDownloader.download(
        url: attachment,
        fileName: attachment.split("/").last,
      );

      debugPrint("=========== CHAT FILE ===========");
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
      return DocumentResult.failure(e.toString());
    } catch (e, s) {
      debugPrint(e.toString());
      debugPrint(s.toString());

      return DocumentResult.failure(e.toString());
    }
  }
}
