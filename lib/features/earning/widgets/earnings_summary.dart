import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class EarningsSummaryCard extends StatefulWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String? percentage;
  final bool isPositive;

  const EarningsSummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.percentage,
    this.isPositive = true,
  });

  @override
  State<EarningsSummaryCard> createState() =>
      _EarningsSummaryCardState();
}

class _EarningsSummaryCardState
    extends State<EarningsSummaryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> fadeAnimation;

  late Animation<Offset> slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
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

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(
        position: slideAnimation,
        child: Container(
          padding: EdgeInsets.all(
            AppSize.w(16),
          ),
          decoration: BoxDecoration(
            color: context.cardBg,
            borderRadius:
            BorderRadius.circular(22),
            border: Border.all(
              color: context.borderColor,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.03),
                blurRadius: 16,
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
                  Container(
                    padding:
                    const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: widget.color
                          .withOpacity(.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      widget.icon,
                      color: widget.color,
                      size: 22,
                    ),
                  ),
                  const Spacer(),
                  if (widget.percentage != null)
                    Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: widget.isPositive
                            ? Colors.green
                            .withOpacity(.12)
                            : Colors.red
                            .withOpacity(.12),
                        borderRadius:
                        BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            widget.isPositive
                                ? Icons
                                .trending_up_rounded
                                : Icons
                                .trending_down_rounded,
                            size: 13,
                            color: widget.isPositive
                                ? Colors.green
                                : Colors.red,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            widget.percentage!,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight:
                              FontWeight.bold,
                              color: widget
                                  .isPositive
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const Spacer(),
              Text(
                widget.value,
                style: TextStyle(
                  fontSize: AppSize.sp(22),
                  fontWeight: FontWeight.bold,
                  color: context.primaryText,
                ),
              ),
              SizedBox(height: AppSize.h(6)),
              Text(
                widget.title,
                style: TextStyle(
                  fontSize: AppSize.sp(13),
                  color: context.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}