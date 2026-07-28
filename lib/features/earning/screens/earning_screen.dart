import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/utils/app_size.dart';
import '../widgets/earnings_card.dart';
import '../widgets/earnings_chart.dart';
import '../widgets/earnings_header.dart';
import '../widgets/earnings_summary.dart';
import '../widgets/transaction_card.dart';
import '../widgets/withdraw_button.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// HEADER
              Padding(
                padding: EdgeInsets.all(AppSpacing.screenPadding),
                child: const EarningsHeader(),
              ),

              Padding(
                padding: EdgeInsets.all(AppSpacing.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TOTAL EARNINGS
                    const TotalEarningsCard(),

                    SizedBox(height: AppSize.h(22)),

                    /// SUMMARY
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 1.20,
                      children: const [
                        EarningsSummaryCard(
                          title: "This Month",
                          value: "₹32,500",
                          icon: Icons.calendar_month_rounded,
                          color: Color(0xff10B981),
                          percentage: "+8%",
                        ),
                        EarningsSummaryCard(
                          title: "Pending",
                          value: "₹7,500",
                          icon: Icons.schedule_rounded,
                          color: Color(0xffF59E0B),
                          percentage: "-2%",
                          isPositive: false,
                        ),
                        EarningsSummaryCard(
                          title: "Completed",
                          value: "₹88,900",
                          icon: Icons.check_circle_rounded,
                          color: Color(0xff2572BC),
                          percentage: "+12%",
                        ),
                        EarningsSummaryCard(
                          title: "Withdrawn",
                          value: "₹81,400",
                          icon: Icons.account_balance_wallet_rounded,
                          color: Color(0xff8B5CF6),
                          percentage: "+5%",
                        ),
                      ],
                    ),

                    SizedBox(height: AppSize.h(26)),

                    /// CHART
                    const MonthlyEarningsChart(),

                    SizedBox(height: AppSize.h(28)),

                    /// TRANSACTIONS HEADER
                    Row(
                      children: [
                        Text(
                          "Recent Transactions",
                          style: TextStyle(
                            fontSize: AppSize.sp(18),
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const Spacer(),

                        TextButton(
                          onPressed: () {},
                          child: const Text("View All"),
                        ),
                      ],
                    ),

                    SizedBox(height: AppSize.h(14)),

                    /// TRANSACTION 1
                    const TransactionCard(
                      patientName: "Rahul Patel",
                      service: "General Consultation",
                      amount: "₹500",
                      paymentMethod: "UPI",
                      date: "08 Jul 2026 • 09:30 AM",
                      status: "Completed",
                    ),

                    /// TRANSACTION 2
                    const TransactionCard(
                      patientName: "Neha Shah",
                      service: "Emergency Consultation",
                      amount: "₹1,200",
                      paymentMethod: "Card",
                      date: "07 Jul 2026 • 06:45 PM",
                      status: "Pending",
                    ),

                    /// TRANSACTION 3
                    const TransactionCard(
                      patientName: "Amit Joshi",
                      service: "Video Consultation",
                      amount: "₹300",
                      paymentMethod: "Cash",
                      date: "06 Jul 2026 • 01:10 PM",
                      status: "Completed",
                    ),

                    SizedBox(height: AppSize.h(26)),

                    /// WITHDRAW BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.account_balance_wallet_rounded),
                        label: const Text("Withdraw Earnings"),
                        onPressed: () {
                          showWithdrawBottomSheet(context);
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(56),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: AppSize.h(30)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
