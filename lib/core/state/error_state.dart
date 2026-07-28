import 'package:flutter/material.dart';

import '../../core/utils/app_size.dart';
import '../../widgets/primary_button.dart';

class ErrorState extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;

  const ErrorState({
    super.key,
    this.title = "Something went wrong",
    this.message =
    "An unexpected error occurred. Please try again.",
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSize.w(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                size: 48,
                color: Colors.red,
              ),
            ),

            SizedBox(height: AppSize.h(24)),

            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppSize.sp(22),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: AppSize.h(10)),

            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppSize.sp(14),
                color: Colors.grey,
                height: 1.6,
              ),
            ),

            SizedBox(height: AppSize.h(28)),

            SizedBox(
              width: AppSize.w(180),
              child: PrimaryButton(
                text: "Try Again",
                onTap: onRetry,
              ),
            ),
          ],
        ),
      ),
    );
  }
}