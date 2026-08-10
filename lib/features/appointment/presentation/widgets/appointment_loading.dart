import 'package:flutter/material.dart';
import 'package:y_to_worry_join/features/appointment/presentation/widgets/shimmer_widget.dart';

import '../../../../core/constants/app_spacing.dart';

class AppointmentLoading extends StatelessWidget {
  const AppointmentLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      itemCount: 6,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (_, __) {
        return const ShimmerWidget(height: 140, borderRadius: 20);
      },
    );
  }
}
