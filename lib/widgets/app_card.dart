import 'package:flutter/material.dart';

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
  });

  final Widget child;

  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;

  final VoidCallback? onTap;

  final Color? color;

  final double? elevation;

  final BorderRadius? borderRadius;

  final Clip? clipBehavior;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: margin ?? EdgeInsets.zero,
      color: color,
      elevation: elevation,
      clipBehavior: clipBehavior ?? Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius:
            borderRadius ??
            (theme.cardTheme.shape is RoundedRectangleBorder
                ? (theme.cardTheme.shape as RoundedRectangleBorder).borderRadius
                : BorderRadius.circular(16)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
