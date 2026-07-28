import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/utils/app_size.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) return "Good Morning";
    if (hour < 17) return "Good Afternoon";
    return "Good Evening";
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),

      child: Container(
        width: double.infinity,

        padding: EdgeInsets.only(
          left: AppSize.w(20),
          right: AppSize.w(20),
          top: MediaQuery.of(context).padding.top + 18,
          bottom: AppSize.h(28),
        ),

        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2572BC), Color(0xFF4FA3FF)],
          ),

          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(32),
            bottomRight: Radius.circular(32),
          ),

          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2572BC).withOpacity(.25),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Stack(
          clipBehavior: Clip.none,
          children: [
            /// TOP RIGHT BIG
            Positioned(top: -120, right: -80, child: _bubble(260, .08)),

            /// TOP LEFT
            Positioned(top: -50, left: -70, child: _bubble(180, .05)),

            /// CENTER
            Positioned(top: 20, right: 90, child: _bubble(90, .06)),

            /// BOTTOM CENTER
            Positioned(bottom: -80, left: 100, child: _bubble(220, .04)),

            /// BOTTOM RIGHT
            Positioned(bottom: -60, right: -40, child: _bubble(140, .05)),

            /// SMALL
            Positioned(top: 70, right: 45, child: _bubble(40, .10)),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    /// Avatar
                    Container(
                      height: 60,
                      width: 60,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(.15),

                        border: Border.all(
                          color: Colors.white.withOpacity(.15),
                        ),
                      ),

                      child: const Center(
                        child: Text(
                          "DP",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: AppSize.w(14)),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            getGreeting(),
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: AppSize.sp(12),
                            ),
                          ),

                          SizedBox(height: AppSize.h(2)),

                          Text(
                            "Dr. Priya Sharma",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: AppSize.sp(22),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Notification
                    Stack(
                      clipBehavior: Clip.none,

                      children: [
                        Container(
                          height: 52,
                          width: 52,

                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.15),
                            shape: BoxShape.circle,

                            border: Border.all(
                              color: Colors.white.withOpacity(.15),
                            ),
                          ),

                          child: const Center(
                            child: Icon(
                              Icons.notifications_none_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),

                        Positioned(
                          top: -2,
                          right: -2,

                          child: Container(
                            height: 20,
                            width: 20,

                            decoration: BoxDecoration(
                              color: const Color(0xFFFF4D4F),
                              shape: BoxShape.circle,

                              border: Border.all(color: Colors.white, width: 2),
                            ),

                            child: const Center(
                              child: Text(
                                "3",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: AppSize.h(18)),

                Row(
                  children: const [
                    Icon(
                      Icons.location_on_rounded,
                      color: Colors.white70,
                      size: 16,
                    ),

                    SizedBox(width: 4),

                    Text(
                      "Ahmedabad, Gujarat",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bubble(double size, double opacity) {
    return Container(
      width: size,
      height: size,

      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
      ),
    );
  }
}
