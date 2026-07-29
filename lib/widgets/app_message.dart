import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

enum AppMessageType { success, error, warning, info }

class AppMessage {
  AppMessage._();

  static void success(BuildContext context, String message) {
    _show(context, message, AppMessageType.success);
  }

  static void error(BuildContext context, String message) {
    _show(context, message, AppMessageType.error);
  }

  static void warning(BuildContext context, String message) {
    _show(context, message, AppMessageType.warning);
  }

  static void info(BuildContext context, String message) {
    _show(context, message, AppMessageType.info);
  }

  static void _show(BuildContext context, String message, AppMessageType type) {
    final messenger = ScaffoldMessenger.of(context);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          elevation: 0,
          backgroundColor: _background(type),
          duration: const Duration(seconds: 3),
          content: Row(
            children: [
              Icon(_icon(type), color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  static Color _background(AppMessageType type) {
    switch (type) {
      case AppMessageType.success:
        return AppColors.success;

      case AppMessageType.error:
        return AppColors.error;

      case AppMessageType.warning:
        return AppColors.warning;

      case AppMessageType.info:
        return AppColors.primary;
    }
  }

  static IconData _icon(AppMessageType type) {
    switch (type) {
      case AppMessageType.success:
        return Icons.check_circle_outline;

      case AppMessageType.error:
        return Icons.error_outline;

      case AppMessageType.warning:
        return Icons.warning_amber_rounded;

      case AppMessageType.info:
        return Icons.info_outline;
    }
  }
}
