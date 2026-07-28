import 'package:flutter/material.dart';

extension ThemeX on BuildContext {

  ThemeData get theme => Theme.of(this);

  bool get isDark =>
      Theme.of(this).brightness ==
          Brightness.dark;

  Color get cardBg =>
      isDark
          ? const Color(0xFF172033)
          : Colors.white;

  Color get softBg =>
      isDark
          ? const Color(0xFF111827)
          : const Color(0xFFF4F7FB);

  Color get borderColor =>
      isDark
          ? const Color(0xFF243041)
          : const Color(0xFFE9EEF5);

  Color get primaryText =>
      isDark
          ? Colors.white
          : const Color(0xFF1F2937);

  Color get secondaryText =>
      isDark
          ? const Color(0xFF94A3B8)
          : const Color(0xFF6B7280);
}