import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_size.dart';
import '../../data/models/appointment_filter.dart';

class AppointmentFilterTabs extends StatelessWidget {
  const AppointmentFilterTabs({
    super.key,
    required this.selectedFilter,
    required this.onChanged,
  });

  final AppointmentFilter selectedFilter;
  final ValueChanged<AppointmentFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.h(48),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: AppointmentFilter.values.length,
        separatorBuilder: (_, __) => SizedBox(width: AppSize.w(AppSpacing.sm)),
        itemBuilder: (context, index) {
          final filter = AppointmentFilter.values[index];
          final selected = filter == selectedFilter;

          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => onChanged(filter),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              padding: EdgeInsets.symmetric(
                horizontal: AppSize.w(18),
                vertical: AppSize.h(12),
              ),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.primary
                    : Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: selected ? AppColors.primary : Colors.grey.shade300,
                ),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(.25),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Center(
                child: Text(
                  _title(filter),
                  style: TextStyle(
                    fontSize: AppSize.sp(14),
                    fontWeight: FontWeight.w600,
                    color: selected
                        ? Colors.white
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _title(AppointmentFilter filter) {
    switch (filter) {
      case AppointmentFilter.all:
        return "All";

      case AppointmentFilter.upcoming:
        return "Upcoming";

      case AppointmentFilter.ongoing:
        return "Ongoing";

      case AppointmentFilter.completed:
        return "Completed";

      case AppointmentFilter.cancelled:
        return "Cancelled";
    }
  }
}
