import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/app_size.dart';
import '../../widgets/primary_button.dart';

class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    this.title = 'Something went wrong',
    this.message =
    'An unexpected error occurred. Please try again.',
    this.buttonText = 'Try Again',
    this.onRetry,
  });

  final String title;
  final String message;
  final String buttonText;

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(
          AppSize.w(AppSpacing.xl),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppSize.w(100),
              height: AppSize.w(100),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                size: 54,
                color: AppColors.error,
              ),
            ),

            SizedBox(
              height: AppSize.h(AppSpacing.xl),
            ),

            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge,
            ),

            SizedBox(
              height: AppSize.h(AppSpacing.sm),
            ),

            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.6,
              ),
            ),

            SizedBox(
              height: AppSize.h(AppSpacing.xl),
            ),

            SizedBox(
              width: AppSize.w(180),
              child: PrimaryButton(
                text: buttonText,
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ),
          ],
        ),
      ),
    );
  }
}