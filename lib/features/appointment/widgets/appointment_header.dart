import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/app_size.dart';

class AppointmentHeaderCard extends StatelessWidget {
  final int availableSlots;
  final int todayAppointments;

  final VoidCallback onCreateSlot;
  final VoidCallback onManageSlots;

  const AppointmentHeaderCard({
    super.key,
    required this.availableSlots,
    required this.todayAppointments,
    required this.onCreateSlot,
    required this.onManageSlots,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Container(
      padding: EdgeInsets.all(AppSize.w(20)),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.20),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Stack(
        children: [

          /// Decorative Bubble
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              height: 130,
              width: 130,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.08),
                shape: BoxShape.circle,
              ),
            ),
          ),

          Positioned(
            left: -25,
            bottom: -40,
            child: Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.05),
                shape: BoxShape.circle,
              ),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Appointment Management",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: AppSize.sp(18),
                ),
              ),

              SizedBox(height: AppSize.h(6)),

              Text(
                "Manage your available slots and today's bookings.",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: AppSize.sp(12),
                ),
              ),

              SizedBox(height: AppSize.h(20)),

              Row(
                children: [

                  Expanded(
                    child: _buildStatCard(
                      title: "Available Slots",
                      value: "$availableSlots",
                      icon: Icons.schedule_rounded,
                    ),
                  ),

                  SizedBox(width: AppSize.w(12)),

                  Expanded(
                    child: _buildStatCard(
                      title: "Today's Booking",
                      value: "$todayAppointments",
                      icon: Icons.calendar_today_rounded,
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppSize.h(20)),

              Row(
                children: [

                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onCreateSlot,

                      icon: const Icon(Icons.add),

                      label: const Text("Create Slot"),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.primary,
                        elevation: 0,
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: AppSize.w(12)),

                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onManageSlots,

                      icon: const Icon(Icons.edit_calendar),

                      label: const Text("Manage"),

                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(48),
                        side: BorderSide(
                          color: Colors.white.withOpacity(.6),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.12),
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        children: [

          Icon(
            icon,
            color: Colors.white,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}