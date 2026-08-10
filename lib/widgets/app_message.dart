import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

enum AppMessageType {
  success,
  error,
  warning,
  info,
}

class AppMessage {
  AppMessage._();

  static void success(
      BuildContext context,
      String message,
      ) {
    _show(
      context,
      message,
      AppMessageType.success,
    );
  }

  static void error(
      BuildContext context,
      String message,
      ) {
    _show(
      context,
      message,
      AppMessageType.error,
    );
  }

  static void warning(
      BuildContext context,
      String message,
      ) {
    _show(
      context,
      message,
      AppMessageType.warning,
    );
  }

  static void info(
      BuildContext context,
      String message,
      ) {
    _show(
      context,
      message,
      AppMessageType.info,
    );
  }

  static void _show(
      BuildContext context,
      String message,
      AppMessageType type,
      ) {
    final messenger = ScaffoldMessenger.of(context);
    final theme = Theme.of(context);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          elevation: 0,
          backgroundColor: Colors.transparent,
          duration: const Duration(seconds: 3),
          margin: EdgeInsets.fromLTRB(
            16,
            MediaQuery.of(context).padding.top + 10,
            16,
            0,
          ),
          padding: EdgeInsets.zero,
          content: Container(
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _color(type).withOpacity(.25),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: _color(type).withOpacity(.12),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    _icon(type),
                    color: _color(type),
                    size: 22,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _title(type),
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        message,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.4,
                          color: theme.textTheme.bodyMedium?.color
                              ?.withOpacity(.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
  }

  static String _title(
      AppMessageType type,
      ) {
    switch (type) {
      case AppMessageType.success:
        return "Success";

      case AppMessageType.error:
        return "Error";

      case AppMessageType.warning:
        return "Warning";

      case AppMessageType.info:
        return "Information";
    }
  }

  static Color _color(
      AppMessageType type,
      ) {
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

  static IconData _icon(
      AppMessageType type,
      ) {
    switch (type) {
      case AppMessageType.success:
        return Icons.check_circle_rounded;

      case AppMessageType.error:
        return Icons.cancel_rounded;

      case AppMessageType.warning:
        return Icons.warning_amber_rounded;

      case AppMessageType.info:
        return Icons.info_rounded;
    }
  }
}