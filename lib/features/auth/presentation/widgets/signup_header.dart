import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_size.dart';

class SignupHeader extends StatelessWidget {
  const SignupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);

    return Column(
      children: [
        Hero(
          tag: "app_logo",
          child: Image.asset("assets/logo/logo.png", width: AppSize.w(90)),
        ),

        SizedBox(height: AppSize.h(AppSpacing.md)),

        Text(
          "Create Your Account",
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: AppColors.heading,
            fontWeight: FontWeight.w700,
          ),
        ),

        SizedBox(height: AppSize.h(8)),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSize.w(20)),
          child: Text(
            "Become a Verified Professional Complete your profile in a few simple steps.",
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ),
      ],
    );
  }
}
