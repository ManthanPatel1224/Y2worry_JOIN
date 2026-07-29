import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/app_size.dart';
import '../../widgets/primary_button.dart';

class NoInternetState extends StatelessWidget {
  const NoInternetState({
    super.key,
    this.onRetry,
    this.title = 'No Internet Connection',
    this.subtitle =
    'Please check your internet connection and try again.',
    this.buttonText = 'Retry',
  });

  final VoidCallback? onRetry;

  final String title;
  final String subtitle;
  final String buttonText;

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
                color: AppColors.warning.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.wifi_off_rounded,
                size: 54,
                color: AppColors.warning,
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
              subtitle,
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