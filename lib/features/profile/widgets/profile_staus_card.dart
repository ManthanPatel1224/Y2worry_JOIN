import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class ProfileStatsCard extends StatelessWidget {
  const ProfileStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.w(18),
        vertical: AppSize.h(18),
      ),
      decoration: BoxDecoration(
        color: context.cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: context.borderColor,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _item(
              context,
              icon: Icons.people_alt_rounded,
              color: const Color(0xff2572BC),
              value: "248",
              title: "Patients",
            ),
          ),

          Container(
            width: 1,
            height: AppSize.h(60),
            color: context.borderColor,
          ),

          Expanded(
            child: _item(
              context,
              icon: Icons.calendar_month_rounded,
              color: const Color(0xff10B981),
              value: "156",
              title: "Appointments",
            ),
          ),

          Container(
            width: 1,
            height: AppSize.h(60),
            color: context.borderColor,
          ),

          Expanded(
            child: _item(
              context,
              icon: Icons.star_rounded,
              color: const Color(0xffF59E0B),
              value: "4.9",
              title: "Rating",
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
      BuildContext context, {
        required IconData icon,
        required Color color,
        required String value,
        required String title,
      }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: AppSize.w(46),
          width: AppSize.w(46),
          decoration: BoxDecoration(
            color: color.withOpacity(.10),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: color,
            size: 22,
          ),
        ),

        SizedBox(height: AppSize.h(12)),

        Text(
          value,
          style: TextStyle(
            fontSize: AppSize.sp(22),
            fontWeight: FontWeight.bold,
            color: context.primaryText,
          ),
        ),

        SizedBox(height: AppSize.h(4)),

        Text(
          title,
          style: TextStyle(
            fontSize: AppSize.sp(12),
            color: context.secondaryText,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}