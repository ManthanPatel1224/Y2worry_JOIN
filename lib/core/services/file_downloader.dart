import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class FileDownloader {
  const FileDownloader._();

  static final Dio _dio = Dio();

  static Future<File> download({
    required String url,
    required String fileName,
    bool forceDownload = false,
  }) async {
    try {
      final directory = await getTemporaryDirectory();

      final file = File("${directory.path}/$fileName");

      if (!forceDownload && await file.exists()) {
        debugPrint("Using cached file:");
        debugPrint(file.path);

        return file;
      }

      await _dio.download(
        url,
        file.path,
        deleteOnError: true,
        onReceiveProgress: (received, total) {
          if (total <= 0) return;

          final progress = ((received / total) * 100).toStringAsFixed(0);

          debugPrint("Downloading $progress%");
        },
      );

      debugPrint("=========== DOWNLOAD COMPLETE ===========");
      debugPrint("Path   : ${file.path}");
      debugPrint("Exists : ${await file.exists()}");
      debugPrint("Length : ${await file.length()}");

      return file;
    } on DioException catch (e) {
      debugPrint("=========== DOWNLOAD ERROR ===========");
      debugPrint(e.toString());

      rethrow;
    } catch (e, s) {
      debugPrint("=========== UNKNOWN ERROR ===========");
      debugPrint(e.toString());
      debugPrint(s.toString());

      rethrow;
    }
  }

  static Future<bool> exists(String fileName) async {
    final directory = await getTemporaryDirectory();

    return File("${directory.path}/$fileName").exists();
  }

  static Future<void> clearCache() async {
    final directory = await getTemporaryDirectory();

    if (directory.existsSync()) {
      directory.deleteSync(recursive: true);
    }
  }
}
