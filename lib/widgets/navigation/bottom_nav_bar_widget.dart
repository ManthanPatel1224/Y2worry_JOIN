import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/theme_extensions.dart';
import '../../core/utils/app_size.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  final int currentIndex;

  final Function(int) onTap;

  final int unreadCount;

  const BottomNavigationBarWidget({
    super.key,

    required this.currentIndex,

    required this.onTap,

    this.unreadCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);

    final bottomPadding = MediaQuery.of(context).padding.bottom;

    final width = MediaQuery.of(context).size.width;

    final itemWidth = width / 5;

    return Container(
      padding: EdgeInsets.only(
        top: AppSize.h(10),

        bottom: bottomPadding > 0 ? bottomPadding : AppSize.h(12),
      ),

      decoration: BoxDecoration(
        color: context.cardBg,

        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),

          topRight: Radius.circular(24),
        ),

        border: Border(top: BorderSide(color: context.borderColor)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),

            blurRadius: 18,

            offset: const Offset(0, -4),
          ),
        ],
      ),

      child: SizedBox(
        height: AppSize.h(65),

        child: Stack(
          children: [
            /// INDICATOR
            AnimatedPositioned(
              duration: const Duration(milliseconds: 320),

              curve: Curves.easeOutExpo,

              left: itemWidth * currentIndex + (itemWidth / 2 - 13),

              bottom: 0,

              child: Container(
                width: 26,

                height: 3,

                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,

                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: _buildItem(context, Icons.home_rounded, "Home", 0),
                ),

                Expanded(
                  child: _buildItem(
                    context,
                    Icons.calendar_month_rounded,
                    "Appointment",
                    1,
                  ),
                ),

                Expanded(
                  child: _buildItem(
                    context,
                    Icons.currency_rupee_rounded,
                    "Earning",
                    2,
                  ),
                ),

                Expanded(child: _buildMessageItem(context)),

                Expanded(
                  child: _buildItem(
                    context,
                    Icons.person_outline_rounded,
                    "Profile",
                    4,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(
    BuildContext context,

    IconData icon,

    String label,

    int index,
  ) {
    final theme = Theme.of(context);

    final isSelected = currentIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(18),

      onTap: () {
        HapticFeedback.lightImpact();

        onTap(index);
      },

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          AnimatedScale(
            scale: isSelected ? 1.08 : 1,

            duration: const Duration(milliseconds: 220),

            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),

              padding: EdgeInsets.all(isSelected ? AppSize.w(8) : 0),

              decoration: BoxDecoration(
                color: isSelected
                    ? theme.colorScheme.primary.withOpacity(.12)
                    : Colors.transparent,

                shape: BoxShape.circle,
              ),

              child: Icon(
                icon,

                size: AppSize.sp(22),

                color: isSelected
                    ? theme.colorScheme.primary
                    : context.secondaryText,
              ),
            ),
          ),

          SizedBox(height: AppSize.h(4)),

          Text(
            label,

            style: TextStyle(
              fontSize: AppSize.sp(10),

              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,

              color: isSelected
                  ? theme.colorScheme.primary
                  : context.secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageItem(BuildContext context) {
    return Stack(
      alignment: Alignment.center,

      children: [
        _buildItem(context, Icons.chat_bubble_outline_rounded, "Messages", 3),

        if (unreadCount > 0)
          Positioned(
            top: 8,

            right: 18,

            child: Container(
              padding: const EdgeInsets.all(5),

              decoration: const BoxDecoration(
                color: Colors.red,

                shape: BoxShape.circle,
              ),

              child: Text(
                unreadCount > 9 ? "9+" : "$unreadCount",

                style: const TextStyle(
                  color: Colors.white,

                  fontSize: 9,

                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
