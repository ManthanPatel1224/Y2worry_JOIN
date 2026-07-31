import 'package:flutter/material.dart';

enum StatusChipType { success, error, warning, info, neutral }

class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    this.type = StatusChipType.neutral,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  });

  final String label;
  final StatusChipType type;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    late Color textColor;
    late Color backgroundColor;

    switch (type) {
      case StatusChipType.success:
        textColor = Colors.green.shade700;
        backgroundColor = Colors.green.withOpacity(.10);
        break;

      case StatusChipType.error:
        textColor = colors.error;
        backgroundColor = colors.error.withOpacity(.10);
        break;

      case StatusChipType.warning:
        textColor = Colors.orange.shade700;
        backgroundColor = Colors.orange.withOpacity(.10);
        break;

      case StatusChipType.info:
        textColor = colors.primary;
        backgroundColor = colors.primary.withOpacity(.10);
        break;

      case StatusChipType.neutral:
        textColor = Colors.grey.shade700;
        backgroundColor = Colors.grey.withOpacity(.12);
        break;
    }

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
