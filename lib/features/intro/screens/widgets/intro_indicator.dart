import 'package:flutter/material.dart';

import '../../../../core/utils/app_size.dart';

class IntroIndicator extends StatelessWidget {
  final int currentIndex;
  final int itemCount;

  const IntroIndicator({
    super.key,
    required this.currentIndex,
    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        itemCount,
            (index) {
          final isSelected = currentIndex == index;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            margin: EdgeInsets.symmetric(
              horizontal: AppSize.w(4),
            ),
            width: isSelected ? AppSize.w(26) : AppSize.w(8),
            height: AppSize.h(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: isSelected
                  ? const LinearGradient(
                colors: [
                  Color(0xff2572BC),
                  Color(0xff4FA3FF),
                ],
              )
                  : null,
              color: isSelected
                  ? null
                  : Colors.grey.shade300,
            ),
          );
        },
      ),
    );
  }
}