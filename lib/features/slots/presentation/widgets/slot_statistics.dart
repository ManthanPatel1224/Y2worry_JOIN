import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_size.dart';

class SlotStatistics extends StatelessWidget {
  const SlotStatistics({
    super.key,
    this.availableSlots = 0,
    this.bookedSlots = 0,
    this.upcomingSlots = 0,
  });

  final int availableSlots;
  final int bookedSlots;
  final int upcomingSlots;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatisticCard(
            title: 'Available',
            value: availableSlots.toString(),
            icon: Icons.event_available_rounded,
          ),
        ),
        SizedBox(width: AppSize.w(10)),
        Expanded(
          child: _StatisticCard(
            title: 'Booked',
            value: bookedSlots.toString(),
            icon: Icons.event_busy_rounded,
          ),
        ),
        SizedBox(width: AppSize.w(10)),
        Expanded(
          child: _StatisticCard(
            title: 'Upcoming',
            value: upcomingSlots.toString(),
            icon: Icons.upcoming_rounded,
          ),
        ),
      ],
    );
  }
}

class _StatisticCard extends StatelessWidget {
  const _StatisticCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.w(10),
        vertical: AppSize.h(14),
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            width: AppSize.w(38),
            height: AppSize.w(38),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20, color: AppColors.primary),
          ),

          SizedBox(height: AppSize.h(9)),

          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: AppSize.h(3)),

          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
