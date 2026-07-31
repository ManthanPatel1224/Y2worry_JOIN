import 'package:flutter/material.dart';

import '../../../../core/animations/animated_entrance.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/app_size.dart';

import '../../data/models/dashboard_model.dart';

import '../mappers/dashboard_icon_mapper.dart';

import 'appointment_card.dart';
import 'dashborad_stat_chart.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key, required this.dashboard});

  final DashboardModel dashboard;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final stats = dashboard.stats;
    final appointments = dashboard.appointments;

    final dashboardStats = [
      (
        key: "today_appointments",
        title: "Today's Appointments",
        value: stats.todayAppointments.toString(),
      ),
      (
        key: "total_patients",
        title: "Total Patients",
        value: stats.totalPatients.toString(),
      ),
      (
        key: "month_earnings",
        title: "This Month Earnings",
        value: "₹${stats.monthEarnings}",
      ),
      (key: "rating", title: "Rating", value: stats.rating.toStringAsFixed(1)),
    ];

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSize.h(1)),

          AnimatedEntrance(
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: dashboardStats.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
                childAspectRatio: 1.45,
              ),
              itemBuilder: (context, index) {
                final item = dashboardStats[index];

                return DashboardStatCard(
                  title: item.title,
                  value: item.value,
                  icon: DashboardIconMapper.fromKey(item.key),
                );
              },
            ),
          ),

          SizedBox(height: AppSize.h(24)),

          AnimatedEntrance(
            delay: const Duration(milliseconds: 150),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Today's Accepted Appointments",
                  style: theme.textTheme.titleMedium,
                ),
                TextButton(onPressed: () {}, child: const Text("View All")),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          if (appointments.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Text("No appointments available"),
              ),
            )
          else
            ...appointments.asMap().entries.map((entry) {
              final index = entry.key;
              final appointment = entry.value;

              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: AnimatedEntrance(
                  delay: Duration(milliseconds: 250 + (index * 100)),
                  child: AppointmentCard(
                    patientName: appointment.patientName,
                    dateTime: appointment.dateTime,
                    amount: appointment.amount,
                    status: appointment.status,
                    isEmergency: appointment.isEmergency,
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
