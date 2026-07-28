import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? iconColor;
  final VoidCallback onTap;
  final bool isLogout;

  const ProfileMenuTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.iconColor,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final color =
    isLogout
        ? Colors.red
        : (iconColor ?? const Color(0xff2572BC));

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: AppSize.h(12)),
        padding: EdgeInsets.symmetric(
          horizontal: AppSize.w(16),
          vertical: AppSize.h(15),
        ),
        decoration: BoxDecoration(
          color: context.cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: context.borderColor,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.03),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: AppSize.w(46),
              width: AppSize.w(46),
              decoration: BoxDecoration(
                color: color.withOpacity(.10),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: color,
                size: 22,
              ),
            ),

            SizedBox(width: AppSize.w(14)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: AppSize.sp(15),
                      fontWeight: FontWeight.w600,
                      color: isLogout
                          ? Colors.red
                          : context.primaryText,
                    ),
                  ),

                  if (subtitle != null) ...[
                    SizedBox(height: AppSize.h(3)),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: AppSize.sp(12),
                        color: context.secondaryText,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 18,
              color: context.secondaryText,
            ),
          ],
        ),
      ),
    );
  }
}