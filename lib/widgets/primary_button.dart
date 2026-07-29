import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

enum ButtonVariant { primary, outlined, text, danger }

class PrimaryButton extends StatefulWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.isLoading = false,
    this.loadingText,
    this.enabled = true,
    this.leading,
    this.trailing,

    /// Legacy support
    this.icon,

    this.width,
    this.height = 52,
    this.expand = true,
    this.child,
    this.style,
  });

  final String text;

  final VoidCallback? onPressed;

  final ButtonVariant variant;

  final bool isLoading;

  final String? loadingText;

  final bool enabled;

  /// Preferred icon
  final Widget? leading;

  /// Preferred icon
  final Widget? trailing;

  /// Backward compatibility
  final Widget? icon;

  final double? width;

  final double height;

  final bool expand;

  final Widget? child;

  final ButtonStyle? style;

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  bool _pressed = false;

  bool get _canPress => widget.enabled && !widget.isLoading;

  @override
  Widget build(BuildContext context) {
    final button = AnimatedScale(
      scale: _pressed ? 0.98 : 1,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: Listener(
        onPointerDown: (_) {
          if (_canPress) {
            setState(() => _pressed = true);
          }
        },
        onPointerUp: (_) {
          if (_pressed) {
            setState(() => _pressed = false);
          }
        },
        onPointerCancel: (_) {
          if (_pressed) {
            setState(() => _pressed = false);
          }
        },
        child: _buildButton(context),
      ),
    );

    return widget.expand
        ? SizedBox(width: double.infinity, height: widget.height, child: button)
        : SizedBox(width: widget.width, height: widget.height, child: button);
  }

  Widget _buildButton(BuildContext context) {
    switch (widget.variant) {
      case ButtonVariant.primary:
        return ElevatedButton(
          onPressed: _canPress ? widget.onPressed : null,
          style: widget.style,
          child: _animatedChild(context),
        );

      case ButtonVariant.outlined:
        return OutlinedButton(
          onPressed: _canPress ? widget.onPressed : null,
          style: widget.style,
          child: _animatedChild(context),
        );

      case ButtonVariant.text:
        return TextButton(
          onPressed: _canPress ? widget.onPressed : null,
          style: widget.style,
          child: _animatedChild(context),
        );

      case ButtonVariant.danger:
        return ElevatedButton(
          onPressed: _canPress ? widget.onPressed : null,
          style:
              widget.style ??
              ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: Colors.white,
              ),
          child: _animatedChild(context),
        );
    }
  }

  Widget _animatedChild(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1).animate(animation),
            child: child,
          ),
        );
      },
      child: widget.isLoading
          ? _loadingWidget(context)
          : _contentWidget(context),
    );
  }

  Widget _loadingWidget(BuildContext context) {
    return Row(
      key: const ValueKey('loading'),
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(
            strokeWidth: 2.2,
            valueColor: AlwaysStoppedAnimation<Color>(_loaderColor(context)),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          widget.loadingText ?? 'Please wait...',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: _loaderColor(context),
          ),
        ),
      ],
    );
  }

  Widget _contentWidget(BuildContext context) {
    if (widget.child != null) {
      return widget.child!;
    }

    final leading = widget.leading ?? widget.icon;

    return Row(
      key: const ValueKey('content'),
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leading != null) ...[leading, const SizedBox(width: 8)],

        Flexible(
          child: Text(
            widget.text,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),

        if (widget.trailing != null) ...[
          const SizedBox(width: 8),
          widget.trailing!,
        ],
      ],
    );
  }

  Color _loaderColor(BuildContext context) {
    switch (widget.variant) {
      case ButtonVariant.primary:
      case ButtonVariant.danger:
        return Colors.white;

      case ButtonVariant.outlined:
      case ButtonVariant.text:
        return AppColors.primary;
    }
  }
}
