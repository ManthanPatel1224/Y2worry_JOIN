import 'package:flutter/material.dart';

import '../../../../core/utils/app_size.dart';

class IntroNextButton extends StatelessWidget {
  final bool isLastPage;
  final VoidCallback onTap;

  const IntroNextButton({
    super.key,
    required this.isLastPage,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return SizedBox(
      width: double.infinity,
      height: AppSize.h(56),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xff2572BC),
              Color(0xff4FA3FF),
            ],
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff2572BC).withOpacity(.25),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.15, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: Row(
                  key: ValueKey(isLastPage),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isLastPage ? "Get Started" : "Next",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: AppSize.sp(16),
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    SizedBox(width: AppSize.w(8)),

                    const Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}