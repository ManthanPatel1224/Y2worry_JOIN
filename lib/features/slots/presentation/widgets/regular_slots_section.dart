import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_size.dart';

class RegularSlotsSection extends StatelessWidget {
  const RegularSlotsSection({super.key, this.slots = const []});

  final List<RegularSlotItem> slots;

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
                  Icons.today_rounded,
                  color: AppColors.primary,
                ),
              ),

              SizedBox(width: AppSize.w(12)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Regular Slots',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    SizedBox(height: AppSize.h(3)),

                    Text(
                      'Your regular availability',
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
          // Empty State
          // ==================================================
          if (slots.isEmpty)
            const _RegularSlotsEmptyState()
          else
            Column(
              children: slots
                  .map(
                    (slot) => Padding(
                      padding: EdgeInsets.only(bottom: AppSize.h(10)),
                      child: _RegularSlotCard(slot: slot),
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

class _RegularSlotsEmptyState extends StatelessWidget {
  const _RegularSlotsEmptyState();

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
              Icons.event_busy_rounded,
              size: 27,
              color: AppColors.primary,
            ),
          ),

          SizedBox(height: AppSize.h(12)),

          Text(
            'No regular slots',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: AppSize.h(5)),

          Text(
            'You have not created any regular availability yet.',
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
// Regular Slot Card
// ==================================================

class _RegularSlotCard extends StatelessWidget {
  const _RegularSlotCard({required this.slot});

  final RegularSlotItem slot;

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
          Container(
            width: AppSize.w(40),
            height: AppSize.w(40),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.08),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.access_time_rounded,
              size: 20,
              color: AppColors.primary,
            ),
          ),

          SizedBox(width: AppSize.w(12)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  slot.timeRange,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: AppSize.h(3)),

                Text(
                  '${slot.durationMinutes} minutes',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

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
// This is intentionally NOT the final API model.
// Once the backend contract is finalized, this widget
// will receive the real slot model.

class RegularSlotItem {
  const RegularSlotItem({
    required this.timeRange,
    required this.durationMinutes,
    this.isAvailable = true,
  });

  final String timeRange;
  final int durationMinutes;
  final bool isAvailable;
}
