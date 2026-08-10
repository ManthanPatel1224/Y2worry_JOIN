import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/app_size.dart';
import '../../../data/models/chat_message_model.dart';
import 'chat_bubble.dart';

class ChatMessageList extends StatelessWidget {
  const ChatMessageList({
    super.key,
    required this.messages,
    required this.currentUserId,
    this.controller,
  });

  final List<ChatMessageModel> messages;
  final int currentUserId;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (messages.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.w(40),
          ),
          child: Text(
            "Start your conversation",
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
      ),
      child: ListView.builder(
        controller: controller,
        reverse: true,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: EdgeInsets.fromLTRB(
          AppSize.w(16),
          AppSize.h(90),
          AppSize.w(16),
          AppSize.h(18),
        ),
        itemCount: messages.length,
        itemBuilder: (context, index) {

          final message = messages[messages.length - 1 - index];

          final isMine =
              message.senderId == currentUserId;

          final bool showDate;

          if (index == messages.length - 1) {
            showDate = true;
          } else {
            final previous =
            messages[messages.length - index - 2];

            showDate = !_isSameDay(
              previous.createdAt,
              message.createdAt,
            );
          }

          final bool isLastInGroup;

          if (index == 0) {
            isLastInGroup = true;
          } else {
            final next =
            messages[messages.length - index];

            isLastInGroup =
                next.senderId != message.senderId;
          }

          return Column(
            children: [
              if (showDate) ...[
                SizedBox(height: AppSize.h(8)),
                _DateChip(date: message.createdAt),
                SizedBox(height: AppSize.h(18)),
              ],

              Padding(
                padding: EdgeInsets.only(
                  top: AppSize.h(2),

                  bottom: isLastInGroup
                      ? AppSize.h(8)
                      : AppSize.h(2),
                ),
                child: ChatBubble(
                  message: message,
                  isMine: isMine,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  bool _isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) return false;

    final da = a.toLocal();
    final db = b.toLocal();

    return da.year == db.year &&
        da.month == db.month &&
        da.day == db.day;
  }
}

class _DateChip extends StatelessWidget {
  const _DateChip({
    required this.date,
  });

  final DateTime? date;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSize.w(14),
          vertical: AppSize.h(6),
        ),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: AppColors.border,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.03),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          _format(date),
          style: theme.textTheme.labelMedium?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  String _format(DateTime? date) {
    if (date == null) return "";

    final local = date.toLocal();
    final now = DateTime.now();

    final today = DateTime(
      now.year,
      now.month,
      now.day,
    );

    final message = DateTime(
      local.year,
      local.month,
      local.day,
    );

    if (message == today) {
      return "Today";
    }

    if (message ==
        today.subtract(
          const Duration(days: 1),
        )) {
      return "Yesterday";
    }

    return DateFormat("dd MMM yyyy")
        .format(local);
  }
}