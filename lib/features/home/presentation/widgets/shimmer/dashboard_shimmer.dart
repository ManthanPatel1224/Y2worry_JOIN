import 'package:flutter/material.dart';
import 'package:y_to_worry_join/features/home/presentation/widgets/shimmer/shimmer_container.dart';

import '../../../../../core/constants/app_spacing.dart';
import 'appointment_card_shimmer.dart';
import 'dashboard_stat_card_shimmer.dart';
import 'home_header_shimmer.dart';

class DashboardShimmer extends StatelessWidget {
  const DashboardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          const HomeHeaderShimmer(),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Stats Grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: AppSpacing.lg,
                    mainAxisSpacing: AppSpacing.lg,
                    childAspectRatio: 1.45,
                  ),
                  itemBuilder: (_, __) => const DashboardStatCardShimmer(),
                ),

                const SizedBox(height: AppSpacing.xxl),

                /// Section Title
                const ShimmerContainer(width: 180, height: 20),

                const SizedBox(height: AppSpacing.lg),

                /// Appointment Cards
                const AppointmentCardShimmer(),
                const AppointmentCardShimmer(),
                const AppointmentCardShimmer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
