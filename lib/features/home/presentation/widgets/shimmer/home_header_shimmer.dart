import 'package:flutter/material.dart';
import 'package:y_to_worry_join/features/home/presentation/widgets/shimmer/shimmer_container.dart';

import '../../../../../core/constants/app_spacing.dart';

class HomeHeaderShimmer extends StatelessWidget {
  const HomeHeaderShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      child: Row(
        children: [
          /// Avatar
          const ShimmerContainer(width: 56, height: 56, shape: BoxShape.circle),

          const SizedBox(width: AppSpacing.lg),

          /// Greeting
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerContainer(width: 120, height: 16),

                SizedBox(height: AppSpacing.sm),

                ShimmerContainer(width: 180, height: 20),
              ],
            ),
          ),

          const SizedBox(width: AppSpacing.lg),

          /// Notification
          ShimmerContainer(width: 44, height: 44, shape: BoxShape.circle),
        ],
      ),
    );
  }
}
