import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class DashboardStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const DashboardStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Container(
      padding: EdgeInsets.all(AppSize.w(14)),

      decoration: BoxDecoration(
        color: context.cardBg,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: context.borderColor),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            size: AppSize.sp(16),
            color: Theme.of(context).colorScheme.primary,
          ),

          SizedBox(height: AppSize.h(4)),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: AppSize.sp(10),
              color: context.secondaryText,
            ),
          ),

          SizedBox(height: AppSize.h(4)),

          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: AppSize.sp(18),
              fontWeight: FontWeight.bold,
              color: context.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}
