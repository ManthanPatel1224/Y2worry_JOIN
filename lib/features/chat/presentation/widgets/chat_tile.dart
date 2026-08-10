import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/app_size.dart';
import '../../../../widgets/app_card.dart';
import '../../data/models/chat_model.dart';

class ChatTile extends StatelessWidget {
  const ChatTile({
    super.key,
    required this.chat,
    required this.onTap,
  });

  final ChatModel chat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);
    final participant = chat.displayParticipant;

    return AppCard(
      margin: EdgeInsets.only(bottom: AppSize.h(12)),
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.w(16),
        vertical: AppSize.h(14),
      ),
      onTap: onTap,
      child: Row(
        children: [
          _buildAvatar(participant?.name ?? ""),

          SizedBox(width: AppSize.w(14)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  participant?.name ?? "Unknown User",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: context.primaryText,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: AppSize.h(4)),

                Text(
                  chat.isActive
                      ? chat.previewText
                      : "Chat is read-only",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: context.secondaryText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: AppSize.w(12)),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatTime(chat.updatedAt),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: context.secondaryText,
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: AppSize.h(10)),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: !chat.isActive
                    ? Icon(
                  Icons.lock_outline_rounded,
                  key: const ValueKey("locked"),
                  size: 22,
                  color: Colors.red,
                )
                    : chat.unreadCount > 0
                    ? Container(
                  key: ValueKey(chat.unreadCount),
                  width: AppSize.w(24),
                  height: AppSize.w(24),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "${chat.unreadCount}",
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
                    : SizedBox(
                  key: const ValueKey("empty"),
                  width: AppSize.w(24),
                  height: AppSize.w(24),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(String name) {
    return Container(
      width: AppSize.w(52),
      height: AppSize.w(52),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            Color(0xFF52B2FF),
          ],
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        name.isNotEmpty ? name[0].toUpperCase() : "?",
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 21,
        ),
      ),
    );
  }

  String _formatTime(DateTime? date) {
    if (date == null) return "";

    final now = DateTime.now();

    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return DateFormat("hh:mm a").format(date.toLocal());
    }

    return DateFormat("dd MMM").format(date.toLocal());
  }
}