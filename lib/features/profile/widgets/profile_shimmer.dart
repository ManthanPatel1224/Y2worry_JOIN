import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/utils/app_size.dart';

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return SingleChildScrollView(
      child: Column(
        children: [

          /// HEADER

          Container(
            width: double.infinity,
            height: AppSize.h(280),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xff2572BC),
                  Color(0xff4FA3FF),
                ],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),

            child: Shimmer.fromColors(
              baseColor: Colors.white24,
              highlightColor: Colors.white54,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Container(
                    height: 90,
                    width: 90,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),

                  SizedBox(height: AppSize.h(16)),

                  Container(
                    height: 16,
                    width: 160,
                    color: Colors.white,
                  ),

                  SizedBox(height: AppSize.h(12)),

                  Container(
                    height: 12,
                    width: 120,
                    color: Colors.white,
                  ),

                  SizedBox(height: AppSize.h(18)),

                  Container(
                    height: 38,
                    width: 110,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(25),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(AppSize.w(18)),
            child: Column(
              children: [

                _card(),

                SizedBox(height: AppSize.h(18)),

                _card(height: 340),

                SizedBox(height: AppSize.h(18)),

                _card(height: 420),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({double height = 140}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}