import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_radius.dart';

class AppButtonTheme {
  AppButtonTheme._();

  static const _minimumSize = Size(double.infinity, 54);

  static final RoundedRectangleBorder _shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppRadius.button),
  );

  /// ==================================================
  /// ELEVATED BUTTON
  /// ==================================================

  static ElevatedButtonThemeData get elevated => ElevatedButtonThemeData(
    style: ButtonStyle(
      elevation: WidgetStateProperty.resolveWith<double>((states) {
        if (states.contains(WidgetState.disabled)) return 0;
        if (states.contains(WidgetState.pressed)) return 1;
        return 2;
      }),

      minimumSize: const WidgetStatePropertyAll(_minimumSize),

      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      ),

      shape: WidgetStatePropertyAll(_shape),

      backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.disabled;
        }

        return AppColors.primary;
      }),

      foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.textDisabled;
        }

        return Colors.white;
      }),

      overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.pressed)) {
          return Colors.white.withOpacity(.08);
        }
        return null;
      }),

      textStyle: const WidgetStatePropertyAll(
        TextStyle(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: .2),
      ),
    ),
  );

  /// ==================================================
  /// OUTLINED BUTTON
  /// ==================================================

  static OutlinedButtonThemeData get outlined => OutlinedButtonThemeData(
    style: ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(_minimumSize),

      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      ),

      shape: WidgetStatePropertyAll(_shape),

      side: WidgetStateProperty.resolveWith<BorderSide>((states) {
        if (states.contains(WidgetState.disabled)) {
          return const BorderSide(color: AppColors.disabled);
        }

        return const BorderSide(color: AppColors.primary, width: 1.2);
      }),

      foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.textDisabled;
        }

        return AppColors.primary;
      }),

      overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.pressed)) {
          return AppColors.primary.withOpacity(.06);
        }

        return null;
      }),

      textStyle: const WidgetStatePropertyAll(
        TextStyle(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: .2),
      ),
    ),
  );

  /// ==================================================
  /// TEXT BUTTON
  /// ==================================================

  static TextButtonThemeData get text => TextButtonThemeData(
    style: ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(0, 48)),

      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),

      shape: WidgetStatePropertyAll(_shape),

      foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.textDisabled;
        }

        return AppColors.primary;
      }),

      overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.pressed)) {
          return AppColors.primary.withOpacity(.06);
        }

        return null;
      }),

      textStyle: const WidgetStatePropertyAll(
        TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: .2),

      ),
    ),
  );
}
