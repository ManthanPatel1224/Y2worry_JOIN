import 'package:flutter/material.dart';

import 'app_bottom_sheet_theme.dart';
import 'app_button_theme.dart';
import 'app_card_theme.dart';
import 'app_colors.dart';
import 'app_dialog_theme.dart';
import 'app_input_theme.dart';
import 'app_text_theme.dart';

class AppTheme {
  AppTheme._();

  /// ==================================================
  /// LIGHT THEME
  /// ==================================================

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    //==================================================
    // COLORS
    //==================================================
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.surface,
      error: AppColors.error,
    ),

    scaffoldBackgroundColor: AppColors.background,
    cardColor: AppColors.card,
    dividerColor: AppColors.divider,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,

    //==================================================
    // APP BAR
    //==================================================
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,
    ),

    //==================================================
    // TYPOGRAPHY
    //==================================================
    textTheme: AppTextTheme.light,

    //==================================================
    // COMPONENT THEMES
    //==================================================
    inputDecorationTheme: AppInputTheme.light,

    elevatedButtonTheme: AppButtonTheme.elevated,
    outlinedButtonTheme: AppButtonTheme.outlined,
    textButtonTheme: AppButtonTheme.text,

    cardTheme: AppCardTheme.light,
    dialogTheme: AppDialogTheme.light,
    bottomSheetTheme: AppBottomSheetTheme.light,
  );

  /// ==================================================
  /// DARK THEME
  /// ==================================================

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    //==================================================
    // COLORS
    //==================================================
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.darkSurface,
      error: AppColors.error,
    ),

    scaffoldBackgroundColor: AppColors.darkBackground,
    cardColor: AppColors.darkCard,
    dividerColor: AppColors.darkDivider,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,

    //==================================================
    // APP BAR
    //==================================================
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      foregroundColor: AppColors.darkTextPrimary,
      elevation: 0,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,
    ),

    //==================================================
    // TYPOGRAPHY
    //==================================================
    textTheme: AppTextTheme.dark,

    //==================================================
    // COMPONENT THEMES
    //==================================================
    inputDecorationTheme: AppInputTheme.dark,

    elevatedButtonTheme: AppButtonTheme.elevated,
    outlinedButtonTheme: AppButtonTheme.outlined,
    textButtonTheme: AppButtonTheme.text,

    cardTheme: AppCardTheme.dark,
    dialogTheme: AppDialogTheme.dark,
    bottomSheetTheme: AppBottomSheetTheme.dark,
  );
}
