import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_size.dart';

class WeeklySlotsSection extends StatelessWidget {
  const WeeklySlotsSection({super.key, this.slots = const []});

  final List<WeeklySlotItem> slots;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSize.w(18)),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==================================================
          // Section Header
          // ==================================================
          Row(
            children: [
              Container(
                width: AppSize.w(42),
                height: AppSize.w(42),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.view_week_rounded,
                  color: AppColors.primary,
                ),
              ),

              SizedBox(width: AppSize.w(12)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Weekly Slots',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: AppSize.h(3)),
                    Text(
                      'Your recurring weekly availability',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              if (slots.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSize.w(10),
                    vertical: AppSize.h(5),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${slots.length}',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: AppSize.h(18)),

          // ==================================================
          // Content
          // ==================================================
          if (slots.isEmpty)
            const _WeeklySlotsEmptyState()
          else
            Column(
              children: slots
                  .map(
                    (slot) => Padding(
                      padding: EdgeInsets.only(bottom: AppSize.h(10)),
                      child: _WeeklySlotCard(slot: slot),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}

// ==================================================
// Empty State
// ==================================================

class _WeeklySlotsEmptyState extends StatelessWidget {
  const _WeeklySlotsEmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.w(18),
        vertical: AppSize.h(24),
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(.35),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            width: AppSize.w(54),
            height: AppSize.w(54),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.date_range_rounded,
              size: 27,
              color: AppColors.primary,
            ),
          ),

          SizedBox(height: AppSize.h(12)),

          Text(
            'No weekly slots',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: AppSize.h(5)),

          Text(
            'You have not created any recurring weekly availability yet.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================
// Weekly Slot Card
// ==================================================

class _WeeklySlotCard extends StatelessWidget {
  const _WeeklySlotCard({required this.slot});

  final WeeklySlotItem slot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSize.w(14)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // --------------------------------------------------
          // Day
          // --------------------------------------------------
          Container(
            width: AppSize.w(48),
            height: AppSize.w(48),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                slot.day.substring(
                  0,
                  slot.day.length >= 3 ? 3 : slot.day.length,
                ),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          SizedBox(width: AppSize.w(12)),

          // --------------------------------------------------
          // Time Information
          // --------------------------------------------------
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  slot.day,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: AppSize.h(3)),

                Text(
                  slot.timeRange,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),

                SizedBox(height: AppSize.h(2)),

                Text(
                  '${slot.durationMinutes} minutes',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // --------------------------------------------------
          // Status
          // --------------------------------------------------
          _StatusBadge(isAvailable: slot.isAvailable),
        ],
      ),
    );
  }
}

// ==================================================
// Status Badge
// ==================================================

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isAvailable});

  final bool isAvailable;

  @override
  Widget build(BuildContext context) {
    final color = isAvailable ? AppColors.primary : AppColors.textSecondary;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.w(9),
        vertical: AppSize.h(5),
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isAvailable ? 'Available' : 'Unavailable',
        style: TextStyle(
          color: color,
          fontSize: AppSize.sp(11),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ==================================================
// Temporary UI Model
// ==================================================
//
// This is only for the current UI layer.
// It will be replaced with the actual API model
// once the backend contract is finalized.

class WeeklySlotItem {
  const WeeklySlotItem({
    required this.day,
    required this.timeRange,
    required this.durationMinutes,
    this.isAvailable = true,
  });

  final String day;
  final String timeRange;
  final int durationMinutes;
  final bool isAvailable;
}
