import 'package:flutter/material.dart';

import '../core/constants/app_spacing.dart';
import 'primary_button.dart';

class ConfirmationDialog {
  ConfirmationDialog._();

  static Future<bool> show(
      BuildContext context, {
        required String title,
        required String message,
        String confirmText = 'Confirm',
        String cancelText = 'Cancel',
        bool isDanger = false,
      }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actionsPadding: const EdgeInsets.all(AppSpacing.md),
        actions: [
          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  text: cancelText,
                  variant: ButtonVariant.outlined,
                  onPressed: () {
                    Navigator.pop(context, false);
                  },
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: PrimaryButton(
                  text: confirmText,
                  variant: isDanger
                      ? ButtonVariant.danger
                      : ButtonVariant.primary,
                  onPressed: () {
                    Navigator.pop(context, true);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );

    return result ?? false;
  }
}