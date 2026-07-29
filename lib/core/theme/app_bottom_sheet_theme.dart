import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_radius.dart';

class AppBottomSheetTheme {
  AppBottomSheetTheme._();

  /// ==================================================
  /// LIGHT
  /// ==================================================

  static BottomSheetThemeData get light =>
      _build(backgroundColor: AppColors.surface);

  /// ==================================================
  /// DARK
  /// ==================================================

  static BottomSheetThemeData get dark =>
      _build(backgroundColor: AppColors.darkSurface);

  /// ==================================================
  /// COMMON BUILDER
  /// ==================================================

  static BottomSheetThemeData _build({required Color backgroundColor}) {
    return BottomSheetThemeData(
      backgroundColor: backgroundColor,
      surfaceTintColor: Colors.transparent,
      modalBackgroundColor: backgroundColor,
      elevation: 0,
      showDragHandle: true,
      dragHandleColor: AppColors.textDisabled,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.bottomSheet),
        ),
      ),
      clipBehavior: Clip.antiAlias,
    );
  }
}
