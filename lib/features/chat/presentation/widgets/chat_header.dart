import 'package:flutter/material.dart';

import '../../../../core/utils/app_size.dart';

class ChatHeader extends StatelessWidget {
  const ChatHeader({super.key, required this.totalChats});

  final int totalChats;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Messages", style: Theme.of(context).textTheme.headlineMedium),

        SizedBox(height: AppSize.h(6)),

        Text(
          "$totalChats Active Conversations",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
