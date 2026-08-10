import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';

import '../../../../../core/services/file_downloader.dart';
import '../../../../../widgets/app_message.dart';

class ChatImageViewerScreen extends StatelessWidget {
  const ChatImageViewerScreen({
    super.key,
    required this.imageUrl,
    this.heroTag,
  });

  final String imageUrl;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            tooltip: "Open",
            icon: const Icon(Icons.open_in_new_rounded),
            onPressed: () async {
              try {
                final file = await FileDownloader.download(
                  url: imageUrl,
                  fileName: imageUrl.split("/").last,
                );

                final result = await OpenFilex.open(file.path);

                if (!context.mounted) return;

                if (result.type != ResultType.done) {
                  AppMessage.error(context, result.message);
                }
              } catch (e) {
                if (!context.mounted) return;

                AppMessage.error(context, e.toString());
              }
            },
          ),
        ],
      ),

      body: Center(
        child: Hero(
          tag: heroTag ?? imageUrl,
          child: InteractiveViewer(
            minScale: 1,
            maxScale: 5,
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, progress) {
                if (progress == null) {
                  return child;
                }

                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.broken_image_rounded,
                    color: Colors.white,
                    size: 60,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
