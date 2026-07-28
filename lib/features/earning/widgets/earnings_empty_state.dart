import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class NoTransactionWidget extends StatelessWidget {
  const NoTransactionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppSize.h(50),
      ),
      child: Column(
        children: [

          Icon(
            Icons.receipt_long_outlined,
            size: 70,
            color: context.secondaryText,
          ),

          SizedBox(height: AppSize.h(18)),

          Text(
            "No Transactions Yet",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: AppSize.sp(18),
            ),
          ),

          SizedBox(height: AppSize.h(8)),

          Text(
            "Completed appointments will appear here.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}