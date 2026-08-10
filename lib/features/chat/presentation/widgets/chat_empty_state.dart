import 'package:flutter/material.dart';

import '../../../../core/utils/app_size.dart';

class ChatEmptyState extends StatelessWidget {
  const ChatEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSize.w(24)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline_rounded,
              size: AppSize.w(72),
              color: Colors.grey,
            ),

            SizedBox(height: AppSize.h(18)),

            Text(
              "No Conversations",
              style: Theme.of(context).textTheme.titleLarge,
            ),

            SizedBox(height: AppSize.h(8)),

            Text(
              "Your conversations will appear here once users start chatting with you.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
