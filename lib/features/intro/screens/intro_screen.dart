import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_to_worry_join/features/intro/screens/widgets/intro_indicator.dart';
import 'package:y_to_worry_join/features/intro/screens/widgets/intro_next_button.dart';
import 'package:y_to_worry_join/features/intro/screens/widgets/intro_page.dart';

import '../../../../core/utils/app_size.dart';
import '../controller/intro_controller.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Consumer<IntroController>(
      builder: (context, controller, child) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                ///-----------------------------
                /// Skip Button
                ///-----------------------------
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSize.w(24),
                    vertical: AppSize.h(10),
                  ),
                  child: Row(
                    children: [
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          controller.skip(context);
                        },
                        child: Text(
                          "Skip",
                          style: TextStyle(
                            color: const Color(0xff2572BC),
                            fontSize: AppSize.sp(15),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                ///-----------------------------
                /// Pages
                ///-----------------------------
                Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    itemCount: controller.pages.length,
                    onPageChanged: controller.onPageChanged,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (_, index) {
                      return IntroPage(
                        intro: controller.pages[index],
                      );
                    },
                  ),
                ),

                ///-----------------------------
                /// Indicator
                ///-----------------------------
                IntroIndicator(
                  currentIndex: controller.currentPage,
                  itemCount: controller.pages.length,
                ),

                SizedBox(height: AppSize.h(30)),

                ///-----------------------------
                /// Next Button
                ///-----------------------------
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSize.w(24),
                  ),
                  child: IntroNextButton(
                    isLastPage: controller.isLastPage,
                    onTap: () {
                      controller.next(context);
                    },
                  ),
                ),

                SizedBox(height: AppSize.h(35)),
              ],
            ),
          ),
        );
      },
    );
  }
}