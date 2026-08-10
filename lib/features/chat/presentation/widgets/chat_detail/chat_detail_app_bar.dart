import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/app_size.dart';
import '../../../data/models/chat_model.dart';

class ChatDetailAppBar extends StatelessWidget {
  const ChatDetailAppBar({super.key, required this.chat});

  final ChatModel chat;

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);

    final participant = chat.displayParticipant;
    final name = participant?.name ?? "Unknown User";

    return Material(
      color: theme.scaffoldBackgroundColor,
      elevation: 6,
      shadowColor: Colors.black.withOpacity(.05),
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(24),
        bottomRight: Radius.circular(24),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + AppSize.h(6),
          left: AppSize.w(18),
          right: AppSize.w(18),
          bottom: AppSize.h(10),
        ),
        child: Row(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => Navigator.pop(context),
              child: Ink(
                width: AppSize.w(42),
                height: AppSize.w(42),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
              ),
            ),

            SizedBox(width: AppSize.w(12)),

            Container(
              width: AppSize.w(46),
              height: AppSize.w(46),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primary, Color(0xff4DB2FF)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(.18),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : "?",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),

            SizedBox(width: AppSize.w(12)),

            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  SizedBox(height: AppSize.h(2)),

                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.success,
                          shape: BoxShape.circle,
                        ),
                      ),

                      SizedBox(width: AppSize.w(6)),

                      Flexible(
                        child: Text(
                          "Active Conversation",
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // InkWell(
            //   borderRadius: BorderRadius.circular(12),
            //   onTap: () {
            //     // TODO: More options
            //   },
            //   child: SizedBox(
            //     width: AppSize.w(40),
            //     height: AppSize.w(40),
            //     child: const Icon(Icons.more_vert_rounded, size: 22),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
