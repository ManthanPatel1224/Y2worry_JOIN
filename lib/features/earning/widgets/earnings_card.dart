import 'package:flutter/material.dart';

import '../../../core/utils/app_size.dart';

class TotalEarningsCard extends StatefulWidget {
  const TotalEarningsCard({super.key});

  @override
  State<TotalEarningsCard> createState() => _TotalEarningsCardState();
}

class _TotalEarningsCardState extends State<TotalEarningsCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    fadeAnimation = Tween(
      begin: 0.0,
      end: 1.0,
    ).animate(_controller);

    slideAnimation = Tween(
      begin: const Offset(0, .15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _bubble(double size, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            Colors.white.withOpacity(opacity),
            Colors.white.withOpacity(0.01),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(
        position: slideAnimation,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppSize.w(22)),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xff2572BC),
                Color(0xff4FA3FF),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff2572BC).withOpacity(.28),
                blurRadius: 22,
                offset: const Offset(0, 12),
              ),
            ],
          ),

          child: Stack(
            children: [

              Positioned(
                top: -70,
                right: -60,
                child: _bubble(190, .15),
              ),

              Positioned(
                bottom: -80,
                left: -50,
                child: _bubble(160, .10),
              ),

              Positioned(
                top: 50,
                right: 70,
                child: _bubble(50, .18),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [

                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.15),
                          borderRadius:
                          BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.account_balance_wallet_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),

                      const Spacer(),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(.18),
                          borderRadius:
                          BorderRadius.circular(30),
                        ),
                        child: const Row(
                          children: [

                            Icon(
                              Icons.trending_up,
                              color: Colors.white,
                              size: 15,
                            ),

                            SizedBox(width: 5),

                            Text(
                              "+18.4%",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppSize.h(24)),

                  const Text(
                    "Total Earnings",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),

                  SizedBox(height: AppSize.h(8)),

                  Text(
                    "₹1,21,400",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: AppSize.sp(34),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: AppSize.h(10)),

                  Row(
                    children: [

                      Icon(
                        Icons.check_circle,
                        color: Colors.green.shade200,
                        size: 18,
                      ),

                      const SizedBox(width: 6),

                      const Text(
                        "₹81,400 available for withdrawal",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppSize.h(26)),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.12),
                      borderRadius:
                      BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [

                        Expanded(
                          child: _item(
                            "Completed",
                            "178",
                          ),
                        ),

                        Container(
                          width: 1,
                          height: 35,
                          color: Colors.white24,
                        ),

                        Expanded(
                          child: _item(
                            "Pending",
                            "12",
                          ),
                        ),

                        Container(
                          width: 1,
                          height: 35,
                          color: Colors.white24,
                        ),

                        Expanded(
                          child: _item(
                            "Cancelled",
                            "4",
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(
      String title,
      String value,
      ) {
    return Column(
      children: [

        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}