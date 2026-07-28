import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/utils/app_size.dart';
import '../widgets/appointment_card.dart';
import '../widgets/dashborad_stat_chart.dart';
import '../widgets/home_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,

      body: SingleChildScrollView(
        child: Column(
          children: [

            const HomeHeader(),

            Padding(
              padding: EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                children: [

                    SizedBox(height: AppSize.h(1)),

                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.6,

                      children: const [
                        DashboardStatCard(
                          title: "Today's Appointment",
                          value: "5",
                          icon: Icons.calendar_today,
                        ),
                        DashboardStatCard(
                          title: "Total Patients",
                          value: "248",
                          icon: Icons.people_alt_outlined,
                        ),
                        DashboardStatCard(
                          title: "This Month Earning",
                          value: "₹32,400",
                          icon: Icons.currency_rupee,
                        ),
                        DashboardStatCard(
                          title: "Rating",
                          value: "4.9",
                          icon: Icons.star_outline,
                        ),
                      ],
                    ),

                    SizedBox(height: AppSize.h(24)),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Today's Accepted Appointments",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text("View All"),
                        ),
                      ],
                    ),

                    const AppointmentCard(
                      patientName: "Priya Patel",
                      dateTime: "Apr 15, 2026 • 10:30 AM",
                      amount: "₹200",
                      status: "Completed",
                    ),

                    const AppointmentCard(
                      patientName: "Anita Patel",
                      dateTime: "Apr 15, 2026 • 10:30 AM",
                      amount: "₹1000",
                      status: "Completed",
                      isEmergency: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
  }
}
