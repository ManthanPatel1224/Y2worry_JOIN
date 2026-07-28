import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class EarningsHeader extends StatefulWidget {
  const EarningsHeader({super.key});

  @override
  State<EarningsHeader> createState() => _EarningsHeaderState();
}

class _EarningsHeaderState extends State<EarningsHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  int selectedIndex = 1;

  final List<String> filters = const [
    "Today",
    "This Month",
    "Last Month",
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, .10),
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

  Widget _buildChip(int index, BuildContext context) {
    final isSelected = selectedIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
            colors: [
              Color(0xff2572BC),
              Color(0xff4FA3FF),
            ],
          )
              : null,
          color: isSelected ? null : context.cardBg,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : context.borderColor,
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: const Color(0xff2572BC).withOpacity(.18),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ]
              : [],
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            fontSize: AppSize.sp(13),
            fontWeight: FontWeight.w600,
            color: isSelected
                ? Colors.white
                : context.secondaryText,
          ),
          child: Text(filters[index]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Earnings",
                        style: TextStyle(
                          fontSize: AppSize.sp(26),
                          fontWeight: FontWeight.bold,
                          color: context.primaryText,
                        ),
                      ),

                      SizedBox(height: AppSize.h(4)),

                      Text(
                        "Track your income & payouts",
                        style: TextStyle(
                          fontSize: AppSize.sp(13),
                          color: context.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),

                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius:
                    BorderRadius.circular(16),
                    onTap: () {},
                    child: Container(
                      height: 46,
                      width: 46,
                      decoration: BoxDecoration(
                        color: context.cardBg,
                        borderRadius:
                        BorderRadius.circular(16),
                        border: Border.all(
                          color: context.borderColor,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                            Colors.black.withOpacity(.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.tune_rounded,
                        color: Color(0xff2572BC),
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: AppSize.h(20)),

            /// FILTERS
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics:
              const BouncingScrollPhysics(),
              child: Row(
                children: List.generate(
                  filters.length,
                      (index) => Padding(
                    padding: EdgeInsets.only(
                      right: AppSize.w(10),
                    ),
                    child: _buildChip(
                      index,
                      context,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}