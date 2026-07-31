import 'package:flutter/material.dart';
import 'package:y_to_worry_join/features/home/presentation/widgets/shimmer/shimmer_container.dart';

import '../../../../../core/constants/app_spacing.dart';
import '../../../../../widgets/app_card.dart';

class DashboardStatCardShimmer extends StatelessWidget {
  const DashboardStatCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          /// Icon
          ShimmerContainer(
            width: 36,
            height: 36,
            shape: BoxShape.circle,
          ),

          /// Title
          ShimmerContainer(
            width: 80,
            height: 12,
          ),

          /// Value
          ShimmerContainer(
            width: 60,
            height: 20,
          ),
        ],
      ),
    );
  }
}