import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/utils/app_size.dart';
import '../app/app_loader.dart';

class LoadingState extends StatelessWidget {
  const LoadingState({
    super.key,
    this.message = 'Loading...',
  });

  final String message;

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
            const AppLoader(
              size: 38,
              strokeWidth: 3,
            ),

            SizedBox(
              height: AppSize.h(AppSpacing.lg),
            ),

            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}