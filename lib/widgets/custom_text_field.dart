import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.hintText,
    this.title,
    this.isRequired = false,
    this.labelText,
    this.helperText,
    this.errorText,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.readOnly = false,
    this.enabled = true,
    this.autofocus = false,
    this.hideCounter = true,
    this.keyboardType,
    this.fillColor,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.focusNode,
    this.nextFocusNode,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.inputFormatters,
    this.autofillHints,
    this.contentPadding,
    this.onChanged,
    this.onTap,
    this.onSuffixTap,
    this.onSubmitted,
    this.onEditingComplete,
  });

  final TextEditingController? controller;
  final String? initialValue;

  final String? hintText;
  final String? title;
  final bool isRequired;
  final String? labelText;
  final String? helperText;
  final String? errorText;

  final String? Function(String?)? validator;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final bool isPassword;
  final bool readOnly;
  final bool enabled;
  final bool autofocus;
  final bool hideCounter;
  final Color? fillColor;

  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;

  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;

  final int maxLines;
  final int? minLines;
  final int? maxLength;

  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;

  final EdgeInsetsGeometry? contentPadding;

  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final VoidCallback? onSuffixTap;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onEditingComplete;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null) ...[
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: widget.title!,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (widget.isRequired)
                  const TextSpan(
                    text: " *",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 8),
        ],

        TextFormField(
          controller: widget.controller,
          initialValue: widget.controller == null ? widget.initialValue : null,

          focusNode: widget.focusNode,

          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          textCapitalization: widget.textCapitalization,

          obscureText: widget.isPassword ? _obscureText : false,

          readOnly: widget.readOnly,
          enabled: widget.enabled,
          autofocus: widget.autofocus,

          maxLines: widget.isPassword ? 1 : widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.maxLength,

          inputFormatters: widget.inputFormatters,
          autofillHints: widget.autofillHints,

          validator: widget.validator,

          onTap: widget.onTap,

          onChanged: widget.onChanged,

          onEditingComplete: widget.onEditingComplete,

          onFieldSubmitted: (value) {
            widget.onSubmitted?.call(value);

            if (widget.nextFocusNode != null) {
              widget.nextFocusNode!.requestFocus();
            } else {
              FocusScope.of(context).unfocus();
            }
          },

          style: theme.textTheme.bodyMedium,

          cursorColor: theme.colorScheme.primary,

          decoration: InputDecoration(
            hintText: widget.hintText,
            labelText: widget.labelText,
            helperText: widget.helperText,
            errorText: widget.errorText,
            counterText: widget.hideCounter ? '' : null,

            filled: true,
            fillColor:
                widget.fillColor ??
                (!widget.enabled
                    ? Colors.grey.shade100
                    : widget.readOnly
                    ? Colors.grey.shade50
                    : null),

            contentPadding: widget.contentPadding,
            prefixIcon: widget.prefixIcon,
            suffixIcon: _buildSuffixIcon(),

            alignLabelWithHint: widget.maxLines > 1,
          ),
        ),
      ],
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.isPassword) {
      return IconButton(
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          transitionBuilder: (child, animation) {
            return ScaleTransition(
              scale: animation,
              child: FadeTransition(opacity: animation, child: child),
            );
          },
          child: Icon(
            _obscureText
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            key: ValueKey<bool>(_obscureText),
          ),
        ),
      );
    }

    if (widget.suffixIcon != null) {
      return GestureDetector(
        onTap: widget.onSuffixTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Center(widthFactor: 1, child: widget.suffixIcon!),
        ),
      );
    }

    return null;
  }
}
