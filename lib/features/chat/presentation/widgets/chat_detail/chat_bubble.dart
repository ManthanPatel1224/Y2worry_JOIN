import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/services/chat_document_service.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/app_size.dart';
import '../../../../../widgets/app_message.dart';
import '../../../data/models/chat_message_model.dart';
import 'chat_image_viewer_screen.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message, required this.isMine});

  final ChatMessageModel message;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final bubbleColor = isMine ? AppColors.primary : theme.cardColor;

    final textColor = isMine ? Colors.white : AppColors.textPrimary;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 220),
      tween: Tween(begin: .95, end: 1),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Align(
        alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSize.w(285)),
          child: Container(
            margin: EdgeInsets.symmetric(vertical: AppSize.h(2)),
            padding: EdgeInsets.fromLTRB(
              AppSize.w(14),
              AppSize.h(10),
              AppSize.w(14),
              AppSize.h(8),
            ),
            decoration: BoxDecoration(
              color: bubbleColor,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(22),
                topRight: const Radius.circular(22),
                bottomLeft: Radius.circular(isMine ? 22 : 6),
                bottomRight: Radius.circular(isMine ? 6 : 22),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(isMine ? .04 : .05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildContent(context, textColor),

                SizedBox(height: AppSize.h(6)),

                Align(
                  alignment: Alignment.bottomRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatTime(message.createdAt),
                        style: TextStyle(
                          fontSize: 11,
                          color: isMine
                              ? Colors.white70
                              : AppColors.textSecondary,
                        ),
                      ),

                      if (isMine) ...[
                        SizedBox(width: AppSize.w(4)),
                        Icon(
                          message.isSending
                              ? Icons.schedule_rounded
                              : message.isSeen
                              ? Icons.done_all_rounded
                              : Icons.done_rounded,
                          size: 15,
                          color: Colors.white70,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Color color) {
    if (message.isImage) {
      final imagePath = message.attachment ?? "";

      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ChatImageViewerScreen(
                imageUrl: imagePath,
                heroTag: imagePath,
              ),
            ),
          );
        },
        child: Hero(
          tag: imagePath,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: imagePath.startsWith("http")
                ? Image.network(
                    imagePath,
                    width: AppSize.w(220),
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;

                      return SizedBox(
                        width: AppSize.w(220),
                        height: AppSize.h(180),
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    },
                  )
                : Image.file(
                    File(imagePath),
                    width: AppSize.w(220),
                    fit: BoxFit.cover,
                  ),
          ),
        ),
      );
    }

    if (message.isFile) {
      return InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () async {
          final result = await ChatDocumentService.open(message);

          if (!context.mounted) return;

          if (!result.success) {
            AppMessage.error(
              context,
              result.message ?? "Unable to open document.",
            );
          }
        },
        child: Container(
          padding: EdgeInsets.all(AppSize.w(12)),
          decoration: BoxDecoration(
            color: isMine
                ? Colors.white.withOpacity(.15)
                : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.picture_as_pdf_rounded,
                size: 28,
                color: isMine ? Colors.white : Colors.red,
              ),

              SizedBox(width: AppSize.w(10)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      message.attachment?.split("/").last ?? "Document",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: AppSize.h(2)),

                    Text(
                      "Tap to open",
                      style: TextStyle(
                        color: isMine
                            ? Colors.white70
                            : AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Text(
      message.message,
      style: TextStyle(color: color, fontSize: 15, height: 1.45),
    );
  }

  String _formatTime(DateTime? date) {
    if (date == null) return "";

    return DateFormat("hh:mm a").format(date.toLocal());
  }
}
