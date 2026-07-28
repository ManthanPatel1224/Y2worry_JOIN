import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class AppointmentCardShimmer extends StatelessWidget {
  const AppointmentCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Container(
      margin: EdgeInsets.only(
        bottom: AppSize.h(16),
      ),

      padding: EdgeInsets.all(
        AppSize.w(16),
      ),

      decoration: BoxDecoration(
        color: context.cardBg,
        borderRadius: BorderRadius.circular(24),
      ),

      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,

        child: Column(
          children: [

            /// HEADER

            Row(
              children: [

                Container(
                  height: 56,
                  width: 56,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),

                SizedBox(width: AppSize.w(14)),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [

                      Container(
                        height: 14,
                        width: AppSize.w(120),
                        color: Colors.white,
                      ),

                      SizedBox(height: AppSize.h(8)),

                      Container(
                        height: 10,
                        width: AppSize.w(80),
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),

                Container(
                  height: 28,
                  width: 70,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                ),
              ],
            ),

            SizedBox(height: AppSize.h(20)),

            Row(
              children: [

                Expanded(
                  child: Container(
                    height: 12,
                    color: Colors.white,
                  ),
                ),

                SizedBox(width: AppSize.w(20)),

                Expanded(
                  child: Container(
                    height: 12,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            SizedBox(height: AppSize.h(24)),

            Row(
              children: [

                Expanded(
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                  ),
                ),

                SizedBox(width: AppSize.w(10)),

                Expanded(
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                  ),
                ),

                SizedBox(width: AppSize.w(10)),

                Expanded(
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}