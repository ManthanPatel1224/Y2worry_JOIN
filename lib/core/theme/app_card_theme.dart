import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_radius.dart';

class AppCardTheme {
  AppCardTheme._();

  /// ==================================================
  /// LIGHT
  /// ==================================================

  static CardThemeData get light => _build(
    color: Colors.white,
    borderColor: const Color(0xFFD8E0EA),
    shadowColor: Colors.black.withOpacity(0.08),
    elevation: 3,
  );

  /// ==================================================
  /// DARK
  /// ==================================================

  static CardThemeData get dark => _build(
    color: AppColors.darkCard,
    borderColor: const Color(0xFF30363D),
    shadowColor: Colors.black.withOpacity(0.35),
    elevation: 2,
  );

  /// ==================================================
  /// COMMON BUILDER
  /// ==================================================

  static CardThemeData _build({
    required Color color,
    required Color borderColor,
    required Color shadowColor,
    required double elevation,
  }) {
    return CardThemeData(
      color: color,
      elevation: elevation,
      shadowColor: shadowColor,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card + 2),
        side: BorderSide(color: borderColor, width: 1),
      ),
    );
  }
}
