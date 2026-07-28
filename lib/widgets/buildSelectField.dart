import 'package:flutter/material.dart';

import '../../core/theme/theme_extensions.dart';
import '../../core/utils/app_size.dart';

class Buildselectfield extends StatefulWidget {
  final String title;
  final String? errorText;
  final VoidCallback? onTap;

  final IconData? icon;
  final double? size;

  const Buildselectfield({
    super.key,

    required this.title,

    this.errorText,
    this.onTap,

    this.icon,
    this.size,
  });

  @override
  State<Buildselectfield> createState() => _BuildselectfieldState();
}

class _BuildselectfieldState extends State<Buildselectfield> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);

    final bool isSelected = !widget.title.toLowerCase().contains("select");

    return Padding(
      padding: EdgeInsets.only(top: AppSize.h(12)),

      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),

        scale: isPressed ? 0.988 : 1,

        child: Material(
          color: Colors.transparent,

          borderRadius: BorderRadius.circular(18),

          child: InkWell(
            borderRadius: BorderRadius.circular(18),

            splashColor: theme.colorScheme.primary.withOpacity(.05),

            highlightColor: Colors.transparent,

            onTapDown: (_) {
              setState(() {
                isPressed = true;
              });
            },

            onTapUp: (_) {
              setState(() {
                isPressed = false;
              });

              widget.onTap?.call();
            },

            onTapCancel: () {
              setState(() {
                isPressed = false;
              });
            },

            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),

              curve: Curves.easeOut,

              padding: EdgeInsets.symmetric(
                horizontal: AppSize.w(13),

                vertical: AppSize.h(11),
              ),

              decoration: BoxDecoration(
                color: context.isDark ? const Color(0xFF172033) : Colors.white,

                borderRadius: BorderRadius.circular(18),

                border: Border.all(
                  color: widget.errorText != null
                      ? Colors.red.withOpacity(.7)
                      : isSelected
                      ? theme.colorScheme.primary.withOpacity(.28)
                      : context.isDark
                      ? const Color(0xFF243041)
                      : const Color(0xFFE7ECF3),
                ),

                boxShadow: [
                  BoxShadow(
                    color: context.isDark
                        ? Colors.black.withOpacity(.12)
                        : Colors.black.withOpacity(.025),

                    blurRadius: 10,

                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Row(
                children: [
                  /// =====================
                  /// ICON BOX
                  /// =====================
                  Container(
                    height: AppSize.w(36),

                    width: AppSize.w(36),

                    decoration: BoxDecoration(
                      color: isSelected
                          ? theme.colorScheme.primary.withOpacity(.10)
                          : context.isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFF4F7FB),

                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Icon(
                      widget.icon ?? Icons.category_rounded,

                      size: widget.size ?? AppSize.sp(17),

                      color: isSelected
                          ? theme.colorScheme.primary
                          : context.secondaryText,
                    ),
                  ),

                  SizedBox(width: AppSize.w(10)),

                  /// =====================
                  /// TEXT
                  /// =====================
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Selection",

                          style: TextStyle(
                            fontSize: AppSize.sp(9),

                            fontWeight: FontWeight.w500,

                            color: context.secondaryText,
                          ),
                        ),

                        SizedBox(height: AppSize.h(2)),

                        Text(
                          widget.title,

                          maxLines: 1,

                          overflow: TextOverflow.ellipsis,

                          style: TextStyle(
                            fontSize: AppSize.sp(12),

                            fontWeight: FontWeight.w600,

                            color: isSelected
                                ? theme.colorScheme.primary
                                : context.primaryText,
                          ),
                        ),

                        if (widget.errorText != null)
                          Padding(
                            padding: EdgeInsets.only(top: AppSize.h(3)),

                            child: Text(
                              widget.errorText!,

                              style: TextStyle(
                                color: Colors.red,

                                fontSize: AppSize.sp(9),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  /// =====================
                  /// ARROW
                  /// =====================
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 180),

                    turns: isPressed ? .10 : 0,

                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,

                      size: AppSize.sp(21),

                      color: isSelected
                          ? theme.colorScheme.primary
                          : context.secondaryText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
