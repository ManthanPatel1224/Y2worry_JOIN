import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/app_size.dart';

enum PasswordStrength {
  weak,
  medium,
  strong,
}

class PasswordStrengthIndicator extends StatelessWidget {
  const PasswordStrengthIndicator({
    super.key,
    required this.password,
  });

  final String password;

  PasswordStrength get strength {
    if (password.isEmpty) {
      return PasswordStrength.weak;
    }

    final hasUpper = password.contains(RegExp(r'[A-Z]'));
    final hasLower = password.contains(RegExp(r'[a-z]'));
    final hasNumber = password.contains(RegExp(r'[0-9]'));
    final hasSpecial = password.contains(
      RegExp(r'[!@#\$%^&*(),.?":{}|<>]'),
    );

    final score = [
      hasUpper,
      hasLower,
      hasNumber,
      hasSpecial,
      password.length >= 8,
    ].where((e) => e).length;

    if (score >= 5) {
      return PasswordStrength.strong;
    }

    if (score >= 3) {
      return PasswordStrength.medium;
    }

    return PasswordStrength.weak;
  }

  Color get color {
    switch (strength) {
      case PasswordStrength.weak:
        return AppColors.error;

      case PasswordStrength.medium:
        return AppColors.warning;

      case PasswordStrength.strong:
        return AppColors.success;
    }
  }

  String get title {
    switch (strength) {
      case PasswordStrength.weak:
        return "Weak Password";

      case PasswordStrength.medium:
        return "Medium Password";

      case PasswordStrength.strong:
        return "Strong Password";
    }
  }

  double get progress {
    switch (strength) {
      case PasswordStrength.weak:
        return .33;

      case PasswordStrength.medium:
        return .66;

      case PasswordStrength.strong:
        return 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (password.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(
        top: AppSize.h(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              color: color,
              backgroundColor: color.withOpacity(.15),
            ),
          ),

          SizedBox(height: AppSize.h(8)),

          Row(
            children: [
              Icon(
                Icons.shield_rounded,
                color: color,
                size: 18,
              ),

              SizedBox(width: AppSize.w(6)),

              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}