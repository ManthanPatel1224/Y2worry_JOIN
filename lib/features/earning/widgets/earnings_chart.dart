import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class MonthlyEarningsChart extends StatefulWidget {
  const MonthlyEarningsChart({super.key});

  @override
  State<MonthlyEarningsChart> createState() =>
      _MonthlyEarningsChartState();
}

class _MonthlyEarningsChartState
    extends State<MonthlyEarningsChart>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  final List<FlSpot> spots = const [
    FlSpot(0, 22),
    FlSpot(1, 30),
    FlSpot(2, 24),
    FlSpot(3, 38),
    FlSpot(4, 44),
    FlSpot(5, 37),
    FlSpot(6, 55),
  ];

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return FadeTransition(
      opacity: controller,
      child: Container(
        padding: EdgeInsets.all(AppSize.w(18)),
        decoration: BoxDecoration(
          color: context.cardBg,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: context.borderColor,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.03),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                Text(
                  "Monthly Earnings",
                  style: TextStyle(
                    fontSize: AppSize.sp(17),
                    fontWeight: FontWeight.bold,
                    color: context.primaryText,
                  ),
                ),

                const Spacer(),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xff2572BC)
                        .withOpacity(.10),
                    borderRadius:
                    BorderRadius.circular(30),
                  ),
                  child: const Text(
                    "2026",
                    style: TextStyle(
                      color: Color(0xff2572BC),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: AppSize.h(22)),

            SizedBox(
              height: 240,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: 6,
                  minY: 0,
                  maxY: 60,

                  gridData: FlGridData(
                    drawVerticalLine: false,
                    horizontalInterval: 10,
                    getDrawingHorizontalLine:
                        (value) => FlLine(
                      color: context.borderColor,
                      strokeWidth: 1,
                    ),
                  ),

                  borderData:
                  FlBorderData(show: false),

                  titlesData: FlTitlesData(

                    topTitles:
                    const AxisTitles(),

                    rightTitles:
                    const AxisTitles(),

                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 35,
                        interval: 10,
                        getTitlesWidget:
                            (value, meta) {
                          return Text(
                            "₹${value.toInt()}k",
                            style: TextStyle(
                              fontSize: 10,
                              color: context
                                  .secondaryText,
                            ),
                          );
                        },
                      ),
                    ),

                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget:
                            (value, meta) {
                          const months = [
                            "Jan",
                            "Feb",
                            "Mar",
                            "Apr",
                            "May",
                            "Jun",
                            "Jul",
                          ];

                          return Padding(
                            padding:
                            const EdgeInsets.only(
                              top: 8,
                            ),
                            child: Text(
                              months[value.toInt()],
                              style: TextStyle(
                                color: context
                                    .secondaryText,
                                fontSize: 11,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  lineTouchData: LineTouchData(
                    touchTooltipData:
                    LineTouchTooltipData(
                      tooltipRoundedRadius: 14,
                      getTooltipItems:
                          (spots) {
                        return spots
                            .map(
                              (e) =>
                              LineTooltipItem(
                                "₹${e.y.toInt()}k",
                                const TextStyle(
                                  color:
                                  Colors.white,
                                  fontWeight:
                                  FontWeight
                                      .bold,
                                ),
                              ),
                        )
                            .toList();
                      },
                    ),
                  ),

                  lineBarsData: [

                    LineChartBarData(
                      spots: spots,

                      isCurved: true,

                      color:
                      const Color(0xff2572BC),

                      barWidth: 4,

                      isStrokeCapRound: true,

                      dotData: FlDotData(
                        show: true,
                        getDotPainter:
                            (
                            spot,
                            percent,
                            bar,
                            index,
                            ) {
                          return FlDotCirclePainter(
                            radius: 4,
                            color: const Color(
                                0xff2572BC),
                            strokeWidth: 2,
                            strokeColor:
                            Colors.white,
                          );
                        },
                      ),

                      belowBarData: BarAreaData(
                        show: true,
                        gradient:
                        LinearGradient(
                          begin:
                          Alignment.topCenter,
                          end: Alignment
                              .bottomCenter,
                          colors: [
                            const Color(
                                0xff2572BC)
                                .withOpacity(.35),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}