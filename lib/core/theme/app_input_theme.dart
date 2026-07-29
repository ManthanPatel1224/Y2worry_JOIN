import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import 'app_colors.dart';
import 'app_radius.dart';

class AppInputTheme {
  AppInputTheme._();

  /// ==================================================
  /// LIGHT
  /// ==================================================

  static InputDecorationTheme get light => InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surface,

    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.md,
    ),

    hintStyle: const TextStyle(
      color: AppColors.hint,
    ),

    labelStyle: const TextStyle(
      color: AppColors.textSecondary,
    ),

    errorStyle: const TextStyle(
      color: AppColors.error,
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppRadius.textField,
      ),
      borderSide: const BorderSide(
        color: AppColors.border,
      ),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppRadius.textField,
      ),
      borderSide: const BorderSide(
        color: AppColors.primary,
        width: 1.5,
      ),
    ),

    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppRadius.textField,
      ),
      borderSide: const BorderSide(
        color: AppColors.error,
      ),
    ),

    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppRadius.textField,
      ),
      borderSide: const BorderSide(
        color: AppColors.error,
        width: 1.5,
      ),
    ),
  );

  /// ==================================================
  /// DARK
  /// ==================================================

  static InputDecorationTheme get dark => InputDecorationTheme(
    filled: true,
    fillColor: AppColors.darkSurface,

    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.md,
    ),

    hintStyle: const TextStyle(
      color: AppColors.darkHint,
    ),

    labelStyle: const TextStyle(
      color: AppColors.darkTextSecondary,
    ),

    errorStyle: const TextStyle(
      color: AppColors.error,
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppRadius.textField,
      ),
      borderSide: const BorderSide(
        color: AppColors.darkBorder,
      ),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppRadius.textField,
      ),
      borderSide: const BorderSide(
        color: AppColors.primary,
        width: 1.5,
      ),
    ),

    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppRadius.textField,
      ),
      borderSide: const BorderSide(
        color: AppColors.error,
      ),
    ),

    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        AppRadius.textField,
      ),
      borderSide: const BorderSide(
        color: AppColors.error,
        width: 1.5,
      ),
    ),
  );
}