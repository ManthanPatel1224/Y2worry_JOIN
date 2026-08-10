import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_size.dart';

class CustomDateSlotsSection extends StatelessWidget {
  const CustomDateSlotsSection({super.key, this.slots = const []});

  final List<CustomDateSlotItem> slots;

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
                  Icons.event_rounded,
                  color: AppColors.primary,
                ),
              ),

              SizedBox(width: AppSize.w(12)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Custom Date Slots',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    SizedBox(height: AppSize.h(3)),

                    Text(
                      'Availability created for specific dates',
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
            const _CustomDateSlotsEmptyState()
          else
            Column(
              children: slots
                  .map(
                    (slot) => Padding(
                      padding: EdgeInsets.only(bottom: AppSize.h(10)),
                      child: _CustomDateSlotCard(slot: slot),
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

class _CustomDateSlotsEmptyState extends StatelessWidget {
  const _CustomDateSlotsEmptyState();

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
              Icons.event_note_rounded,
              size: 27,
              color: AppColors.primary,
            ),
          ),

          SizedBox(height: AppSize.h(12)),

          Text(
            'No custom date slots',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: AppSize.h(5)),

          Text(
            'You have not created availability for any specific date yet.',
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
// Custom Date Slot Card
// ==================================================

class _CustomDateSlotCard extends StatelessWidget {
  const _CustomDateSlotCard({required this.slot});

  final CustomDateSlotItem slot;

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
          // Date
          // --------------------------------------------------
          Container(
            width: AppSize.w(50),
            height: AppSize.w(50),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  slot.day,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  slot.month,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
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
                  slot.dateLabel,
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
// This is only a temporary UI structure.
// It will be replaced by the actual backend model
// once the slot API contract is finalized.

class CustomDateSlotItem {
  const CustomDateSlotItem({
    required this.dateLabel,
    required this.day,
    required this.month,
    required this.timeRange,
    required this.durationMinutes,
    this.isAvailable = true,
  });

  final String dateLabel;
  final String day;
  final String month;
  final String timeRange;
  final int durationMinutes;
  final bool isAvailable;
}
