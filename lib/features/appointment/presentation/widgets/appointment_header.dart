import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_size.dart';

class AppointmentHeader extends StatelessWidget {
  const AppointmentHeader({
    super.key,
    required this.totalAppointments,
    required this.upcomingAppointments,
    required this.onCreateSlot,
    required this.onManageSlots,
  });

  final int totalAppointments;
  final int upcomingAppointments;

  final VoidCallback onCreateSlot;
  final VoidCallback onManageSlots;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSize.w(22)),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.18),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _StatItem(
                  title: "Available Slots",
                  value: totalAppointments.toString(),
                ),
              ),

              Container(height: 42, width: 1, color: Colors.white24),

              Expanded(
                child: _StatItem(
                  title: "Today's Booking",
                  value: upcomingAppointments.toString(),
                ),
              ),
            ],
          ),

          SizedBox(height: AppSize.h(24)),

          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: onCreateSlot,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    minimumSize: const Size.fromHeight(54),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.add),
                  label: const Text("Create Slot"),
                ),
              ),

              SizedBox(width: AppSize.w(14)),

              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onManageSlots,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white54),
                    minimumSize: const Size.fromHeight(54),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.event_note_rounded),
                  label: const Text("Manage"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.title, required this.value});

  final String title;

  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: AppSize.sp(28),
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: AppSize.h(4)),

        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white70, fontSize: AppSize.sp(13)),
        ),
      ],
    );
  }
}
