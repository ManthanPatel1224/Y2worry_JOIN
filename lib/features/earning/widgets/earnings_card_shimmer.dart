import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/utils/app_size.dart';

class TransactionCardShimmer extends StatelessWidget {
  const TransactionCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Container(
      margin: EdgeInsets.only(bottom: AppSize.h(14)),
      padding: EdgeInsets.all(AppSize.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          children: [

            Row(
              children: [

                Container(
                  width: 52,
                  height: 52,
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
                        height: 12,
                        width: 120,
                        color: Colors.white,
                      ),

                      SizedBox(height: AppSize.h(8)),

                      Container(
                        height: 10,
                        width: 80,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),

                Column(
                  children: [

                    Container(
                      width: 60,
                      height: 12,
                      color: Colors.white,
                    ),

                    SizedBox(height: AppSize.h(8)),

                    Container(
                      width: 55,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.circular(30),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: AppSize.h(18)),

            Container(
              height: 1,
              color: Colors.white,
            ),

            SizedBox(height: AppSize.h(18)),

            Row(
              children: [

                Container(
                  width: 110,
                  height: 10,
                  color: Colors.white,
                ),

                const Spacer(),

                Container(
                  width: 70,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(30),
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