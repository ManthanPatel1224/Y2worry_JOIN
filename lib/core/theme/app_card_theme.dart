import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_radius.dart';

class AppCardTheme {
  AppCardTheme._();

  /// ==================================================
  /// LIGHT
  /// ==================================================

  static CardThemeData get light =>
      _build(color: AppColors.card, shadowColor: Colors.black12);

  /// ==================================================
  /// DARK
  /// ==================================================

  static CardThemeData get dark =>
      _build(color: AppColors.darkCard, shadowColor: Colors.black26);

  /// ==================================================
  /// COMMON BUILDER
  /// ==================================================

  static CardThemeData _build({
    required Color color,
    required Color shadowColor,
  }) {
    return CardThemeData(
      color: color,
      elevation: 1,
      shadowColor: shadowColor,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(
          color: color == AppColors.card
              ? Colors.grey.shade200
              : Colors.white10,
          width: 1,
        ),
      ),
    );
  }
}
