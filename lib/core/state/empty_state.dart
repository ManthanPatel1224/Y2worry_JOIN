import 'package:flutter/material.dart';

import '../../widgets/primary_button.dart';
import '../constants/app_spacing.dart';
import '../utils/app_size.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    this.icon,
    this.image,
    required this.title,
    required this.subtitle,
    this.buttonText,
    this.onPressed,
    this.iconSize = 80,
    this.spacing,
    this.child,
  });

  /// Optional illustration
  final Widget? image;

  /// Optional icon
  final IconData? icon;

  /// Title
  final String title;

  /// Subtitle
  final String subtitle;

  /// Button
  final String? buttonText;
  final VoidCallback? onPressed;

  /// Custom widget below subtitle
  final Widget? child;

  /// Sizes
  final double iconSize;
  final double? spacing;

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);

    final gap = spacing ?? AppSpacing.lg;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(
          AppSize.w(AppSpacing.xl),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image != null)
              image!
            else
              Icon(
                icon ?? Icons.inbox_outlined,
                size: AppSize.w(iconSize),
                color: theme.colorScheme.outline,
              ),

            SizedBox(
              height: AppSize.h(gap),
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
                height: 1.5,
              ),
            ),

            if (child != null) ...[
              SizedBox(
                height: AppSize.h(AppSpacing.md),
              ),
              child!,
            ],

            if (buttonText != null) ...[
              SizedBox(
                height: AppSize.h(AppSpacing.xl),
              ),
              PrimaryButton(
                text: buttonText!,
                onPressed: onPressed,
              ),
            ],
          ],
        ),
      ),
    );
  }
}