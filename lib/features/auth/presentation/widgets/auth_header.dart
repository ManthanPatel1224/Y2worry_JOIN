import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/utils/app_size.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          AppAssets.logo,
          width: AppSize.w(80),
        ),

        SizedBox(height: AppSize.h(12)),

        Text(
          title,
          style: TextStyle(
            fontSize: AppSize.sp(26),
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),

        SizedBox(height: AppSize.h(8)),

        Text(
          subtitle,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}