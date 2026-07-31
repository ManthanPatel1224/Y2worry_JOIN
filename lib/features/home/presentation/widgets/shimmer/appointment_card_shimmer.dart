import 'package:flutter/material.dart';
import 'package:y_to_worry_join/features/home/presentation/widgets/shimmer/shimmer_container.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../widgets/app_card.dart';

class AppointmentCardShimmer extends StatelessWidget {
  const AppointmentCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.itemSpacing),
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      child: Row(
        children: [
          /// Avatar
          const ShimmerContainer(width: 44, height: 44, shape: BoxShape.circle),

          const SizedBox(width: AppSpacing.itemSpacing),

          /// Patient Details
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerContainer(width: 130, height: 16),

                SizedBox(height: AppSpacing.sm),

                ShimmerContainer(width: 90, height: 12),

                SizedBox(height: AppSpacing.md),

                ShimmerContainer(width: 70, height: 24),
              ],
            ),
          ),

          const SizedBox(width: AppSpacing.itemSpacing),

          /// Amount & Status
          const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ShimmerContainer(width: 60, height: 18),

              SizedBox(height: AppSpacing.md),

              ShimmerContainer(width: 70, height: 24),
            ],
          ),
        ],
      ),
    );
  }
}
