import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_radius.dart';

class AppDialogTheme {
  AppDialogTheme._();

  /// ==================================================
  /// LIGHT
  /// ==================================================

  static DialogThemeData get light =>
      _build(backgroundColor: AppColors.surface);

  /// ==================================================
  /// DARK
  /// ==================================================

  static DialogThemeData get dark =>
      _build(backgroundColor: AppColors.darkSurface);

  /// ==================================================
  /// COMMON BUILDER
  /// ==================================================

  static DialogThemeData _build({required Color backgroundColor}) {
    return DialogThemeData(
      backgroundColor: backgroundColor,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.dialog),
      ),
    );
  }
}
