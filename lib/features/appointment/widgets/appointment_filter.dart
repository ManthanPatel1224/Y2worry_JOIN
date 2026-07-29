import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';
import '../controller/appointment_controller.dart';

class AppointmentFilterTabs extends StatelessWidget {
  const AppointmentFilterTabs({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Consumer<AppointmentController>(
      builder: (_, controller, __) {
        return SizedBox(
          height: AppSize.h(44),

          child: ListView(
            scrollDirection: Axis.horizontal,

            children: [

              _tab(
                context,
                controller,
                "All",
                AppointmentFilter.all,
              ),

              _tab(
                context,
                controller,
                "Today",
                AppointmentFilter.today,
              ),

              _tab(
                context,
                controller,
                "Upcoming",
                AppointmentFilter.upcoming,
              ),

              _tab(
                context,
                controller,
                "Completed",
                AppointmentFilter.completed,
              ),

              _tab(
                context,
                controller,
                "Pending",
                AppointmentFilter.pending,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _tab(
      BuildContext context,
      AppointmentController controller,
      String title,
      AppointmentFilter filter,
      ) {
    final selected = controller.selectedFilter == filter;

    return Padding(
      padding: EdgeInsets.only(right: AppSize.w(10)),

      child: InkWell(
        borderRadius: BorderRadius.circular(16),

        onTap: () {
          controller.changeFilter(filter);
        },

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),

          curve: Curves.easeOutCubic,

          padding: EdgeInsets.symmetric(
            horizontal: AppSize.w(18),
            vertical: AppSize.h(10),
          ),

          decoration: BoxDecoration(
            color: selected
                ? AppColors.primary
                : context.cardBg,

            borderRadius: BorderRadius.circular(16),

            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : context.borderColor,
            ),

            boxShadow: [

              if (selected)

                BoxShadow(
                  color: AppColors.primary.withOpacity(.25),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
            ],
          ),

          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),

            style: TextStyle(
              color: selected
                  ? Colors.white
                  : context.primaryText,

              fontWeight: FontWeight.w600,

              fontSize: AppSize.sp(13),
            ),

            child: Text(title),
          ),
        ),
      ),
    );
  }
}