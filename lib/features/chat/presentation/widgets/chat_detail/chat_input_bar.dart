import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/app_size.dart';
import '../../../../../widgets/app_message.dart';

class ChatInputBar extends StatelessWidget {
  const ChatInputBar({
    super.key,
    required this.controller,
    required this.isSending,
    required this.enabled,
    required this.onSend,
    required this.onGalleryTap,
    required this.onCameraTap,
    required this.onFileTap,
  });

  final bool enabled;

  final TextEditingController controller;
  final bool isSending;

  final VoidCallback onSend;
  final VoidCallback onGalleryTap;
  final VoidCallback onCameraTap;
  final VoidCallback onFileTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      top: false,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.fromLTRB(
          AppSize.w(16),
          AppSize.h(10),
          AppSize.w(16),
          AppSize.h(14),
        ),
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 18,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: enabled
                    ? null
                    : () {
                        AppMessage.info(
                          context,
                          "Appointment is completed. Chat is read-only.",
                        );
                      },
                child: AbsorbPointer(
                  absorbing: !enabled,
                  child: TextField(
                    readOnly: !enabled,
                    controller: controller,
                    minLines: 1,
                    maxLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: enabled
                          ? null
                          : Colors.grey.shade500,
                    ),
                    decoration: InputDecoration(
                      hintText: enabled
                          ? "Type a message..."
                          : "Chat is read-only",
                      filled: true,
                      fillColor: theme.cardColor,

                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 50,
                        minHeight: 50,
                      ),

                      prefixIcon: IconButton(
                        splashRadius: 22,
                        icon: Icon(
                          Icons.add_rounded,
                          color: enabled
                              ? AppColors.primary
                              : Colors.grey.shade400,
                          size: 26,
                        ),
                        onPressed: () {
                          if (!enabled) {
                            AppMessage.info(
                              context,
                              "Appointment is completed. Chat is read-only.",
                            );
                            return;
                          }

                          _showAttachmentSheet(context);
                        },
                      ),

                      contentPadding: EdgeInsets.symmetric(
                        horizontal: AppSize.w(18),
                        vertical: AppSize.h(16),
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(
                          color: enabled
                              ? AppColors.primary
                              : Colors.grey.shade400,
                          width: 1.3,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(width: AppSize.w(10)),

            Material(
              color: AppColors.primary,
              elevation: 6,
              shadowColor: enabled
                  ? AppColors.primary.withOpacity(.35)
                  : Colors.grey.withOpacity(.25),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () {
                  if (!enabled) {
                    AppMessage.info(
                      context,
                      "Appointment is completed. Chat is read-only.",
                    );
                    return;
                  }

                  if (!isSending) {
                    onSend();
                  }
                },
                child: SizedBox(
                  width: 54,
                  height: 54,
                  child: Center(
                    child: isSending
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAttachmentSheet(BuildContext context) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 30),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 45,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),

                const SizedBox(height: 22),

                Text(
                  "Send Attachment",
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 28),

                Row(
                  children: [
                    Expanded(
                      child: _AttachmentCard(
                        icon: Icons.photo_library_rounded,
                        color: Colors.blue,
                        title: "Gallery",
                        onTap: () {
                          Navigator.pop(context);
                          onGalleryTap();
                        },
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: _AttachmentCard(
                        icon: Icons.camera_alt_rounded,
                        color: Colors.green,
                        title: "Camera",
                        onTap: () {
                          Navigator.pop(context);
                          onCameraTap();
                        },
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: _AttachmentCard(
                        icon: Icons.insert_drive_file_rounded,
                        color: Colors.red,
                        title: "Document",
                        onTap: () {
                          Navigator.pop(context);
                          onFileTap();
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AttachmentCard extends StatelessWidget {
  const _AttachmentCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: color.withOpacity(.08),
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color.withOpacity(.12),
              child: Icon(icon, color: color, size: 28),
            ),

            const SizedBox(height: 12),

            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
