import 'package:flutter/material.dart';

import '../../core/utils/app_size.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onPressed;
  final String? buttonText;

  const EmptyState({
    super.key,
    this.icon = Icons.inbox_outlined,
    required this.title,
    required this.subtitle,
    this.onPressed,
    this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSize.w(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Icon(
              icon,
              size: 90,
              color: Colors.grey.shade400,
            ),

            SizedBox(height: AppSize.h(18)),

            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppSize.sp(22),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: AppSize.h(10)),

            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppSize.sp(14),
                color: Colors.grey,
                height: 1.5,
              ),
            ),

            if (buttonText != null) ...[
              SizedBox(height: AppSize.h(25)),

              ElevatedButton(
                onPressed: onPressed,
                child: Text(buttonText!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}