import 'package:flutter/material.dart';

class AppTheme {

  /// =========================
  /// LIGHT COLORS
  /// =========================

  static const Color primary =
  Color(0xFF2572BC);

  static const Color secondary =
  Color(0xFF4FA3FF);

  static const Color accent =
  Color(0xFF00C2A8);

  static const Color background =
  Color(0xFFF7F9FC);

  static const Color card =
      Colors.white;

  static const Color textPrimary =
  Color(0xFF1F2937);

  static const Color textSecondary =
  Color(0xFF6B7280);

  /// =========================
  /// DARK COLORS
  /// =========================

  static const Color darkBackground =
  Color(0xFF0F172A);

  static const Color darkCard =
  Color(0xFF172033);

  static const Color darkTextPrimary =
  Color(0xFFF8FAFC);

  static const Color darkTextSecondary =
  Color(0xFF94A3B8);

  static const Color darkBorder =
  Color(0xFF243041);

  /// =========================
  /// LIGHT THEME
  /// =========================

  static ThemeData lightTheme =
  ThemeData(

    useMaterial3: true,

    brightness: Brightness.light,

    scaffoldBackgroundColor:
    background,

    primaryColor: primary,

    splashColor:
    Colors.transparent,

    highlightColor:
    Colors.transparent,

    dividerColor:
    const Color(0xFFE8EDF5),

    cardColor: card,

    appBarTheme:
    const AppBarTheme(

      backgroundColor:
      Colors.white,

      elevation: 0,

      centerTitle: true,

      surfaceTintColor:
      Colors.transparent,

      iconTheme:
      IconThemeData(
        color: textPrimary,
      ),

      titleTextStyle:
      TextStyle(

        color: textPrimary,

        fontSize: 18,

        fontWeight:
        FontWeight.w600,
      ),
    ),

    colorScheme:
    const ColorScheme.light(

      primary: primary,

      secondary: secondary,

      surface: Colors.white,
    ),

    textTheme:
    const TextTheme(

      bodyLarge:
      TextStyle(
        color: textPrimary,
      ),

      bodyMedium:
      TextStyle(
        color: textPrimary,
      ),

      bodySmall:
      TextStyle(
        color: textSecondary,
      ),

      titleLarge:
      TextStyle(
        color: textPrimary,
      ),

      titleMedium:
      TextStyle(
        color: textPrimary,
      ),
    ),

    cardTheme:
    CardThemeData(

      color: card,

      elevation: 0,

      shadowColor:
      Colors.black12,

      shape:
      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(
          22,
        ),
      ),

      margin:
      const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
    ),

    elevatedButtonTheme:
    ElevatedButtonThemeData(

      style:
      ElevatedButton.styleFrom(

        elevation: 0,

        backgroundColor:
        primary,

        foregroundColor:
        Colors.white,

        shape:
        RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(
            25,
          ),
        ),
      ),
    ),

    dialogTheme:
    DialogThemeData(

      backgroundColor:
      Colors.white,

      shape:
      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(
          28,
        ),
      ),
    ),
  );

  /// =========================
  /// DARK THEME
  /// =========================

  static ThemeData darkTheme =
  ThemeData(

    useMaterial3: true,

    brightness: Brightness.dark,

    scaffoldBackgroundColor:
    darkBackground,

    primaryColor: primary,

    splashColor:
    Colors.transparent,

    highlightColor:
    Colors.transparent,

    dividerColor:
    darkBorder,

    cardColor:
    darkCard,

    appBarTheme:
    const AppBarTheme(

      backgroundColor:
      darkBackground,

      elevation: 0,

      centerTitle: true,

      surfaceTintColor:
      Colors.transparent,

      iconTheme:
      IconThemeData(
        color: darkTextPrimary,
      ),

      titleTextStyle:
      TextStyle(

        color: darkTextPrimary,

        fontSize: 18,

        fontWeight:
        FontWeight.w600,
      ),
    ),

    colorScheme:
    const ColorScheme.dark(

      primary: primary,

      secondary: secondary,

      surface: darkCard,
    ),

    textTheme:
    const TextTheme(

      bodyLarge:
      TextStyle(
        color: darkTextPrimary,
      ),

      bodyMedium:
      TextStyle(
        color: darkTextPrimary,
      ),

      bodySmall:
      TextStyle(
        color: darkTextSecondary,
      ),

      titleLarge:
      TextStyle(
        color: darkTextPrimary,
      ),

      titleMedium:
      TextStyle(
        color: darkTextPrimary,
      ),
    ),

    cardTheme:
    CardThemeData(

      color: darkCard,

      elevation: 0,

      shadowColor:
      Colors.black26,

      shape:
      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(
          22,
        ),
      ),

      margin:
      const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
    ),

    elevatedButtonTheme:
    ElevatedButtonThemeData(

      style:
      ElevatedButton.styleFrom(

        elevation: 0,

        backgroundColor:
        primary,

        foregroundColor:
        Colors.white,

        shape:
        RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(
            25,
          ),
        ),
      ),
    ),

    dialogTheme:
    DialogThemeData(

      backgroundColor:
      darkCard,

      shape:
      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(
          28,
        ),
      ),
    ),
  );
}