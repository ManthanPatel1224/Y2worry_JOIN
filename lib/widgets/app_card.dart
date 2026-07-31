import 'package:flutter/material.dart';

extension CardThemeExtension on ThemeData {
  BorderRadius get cardBorderRadius {
    final shape = cardTheme.shape;

    if (shape is RoundedRectangleBorder) {
      return shape.borderRadius as BorderRadius? ?? BorderRadius.circular(16);
    }

    return BorderRadius.circular(16);
  }
}

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin,
    this.onTap,
    this.color,
    this.elevation,
    this.borderRadius,
    this.clipBehavior,
    this.mouseCursor,
    this.borderOnForeground = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;

  final VoidCallback? onTap;

  final Color? color;
  final double? elevation;

  final BorderRadius? borderRadius;
  final Clip? clipBehavior;

  final MouseCursor? mouseCursor;

  final bool borderOnForeground;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardTheme = theme.cardTheme;

    final resolvedBorderRadius = borderRadius ?? theme.cardBorderRadius;

    final content = Padding(padding: padding, child: child);

    return Card(
      margin: margin ?? EdgeInsets.zero,
      color: color,
      elevation: elevation ?? cardTheme.elevation,
      clipBehavior: clipBehavior ?? Clip.antiAlias,
      borderOnForeground: borderOnForeground,
      shape: RoundedRectangleBorder(borderRadius: resolvedBorderRadius),
      child: onTap == null
          ? content
          : Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onTap,
                borderRadius: resolvedBorderRadius,
                mouseCursor: mouseCursor,
                child: content,
              ),
            ),
    );
  }
}
