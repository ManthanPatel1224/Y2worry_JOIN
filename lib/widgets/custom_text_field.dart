import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {

  final String? hintText;
  final String? labelText;
  final String? errorText;

  final TextEditingController? controller;

  final IconData? prefixIcon;
  final IconData? suffixIcon;

  final bool isPassword;
  final bool isReadonly;

  final VoidCallback? onTap;

  final ValueChanged<String>? onChanged;

  final int maxLine;
  final int? maxLength;

  final bool? enabled;

  final bool hideCounter;

  final TextInputAction? textInputAction;

  final FocusNode? focusNode;

  final TextInputType? keyboardType;

  final Function(String)? onFieldSubmitted;

  const CustomTextField({

    super.key,

    this.hintText,
    this.labelText,
    this.controller,
    this.errorText,

    this.isPassword = false,

    this.prefixIcon,
    this.suffixIcon,

    this.isReadonly = false,

    this.onTap,
    this.onChanged,

    this.maxLine = 1,

    this.maxLength,

    this.enabled = true,

    this.hideCounter = true,

    this.textInputAction,

    this.focusNode,

    this.onFieldSubmitted, this.keyboardType,
  });

  @override
  State<CustomTextField> createState() =>
      _CustomTextFieldState();
}

class _CustomTextFieldState
    extends State<CustomTextField> {

  bool _hiddenPassword = true;

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    final isDark =
        theme.brightness ==
            Brightness.dark;

    final isDisabled =
        widget.enabled == false;

    return Padding(

      padding:
      const EdgeInsets.only(top: 16),

      child: TextFormField(

        focusNode:
        widget.focusNode,

        keyboardType:widget.keyboardType,

        textInputAction:
        widget.textInputAction,

        onFieldSubmitted:
        widget.onFieldSubmitted,

        obscureText:
        widget.isPassword

            ? _hiddenPassword

            : false,

        controller:
        widget.controller,

        maxLines:
        widget.maxLine,

        maxLength:
        widget.maxLength,

        readOnly:
        widget.isReadonly,

        enabled:
        widget.enabled,

        onChanged:
        widget.onChanged,

        onTap:
        widget.onTap,

        style:
        theme.textTheme.bodyMedium
            ?.copyWith(

          color: isDark

              ? Colors.white

              : const Color(0xFF1F2937),

          fontWeight:
          FontWeight.w500,
        ),

        cursorColor:
        theme.colorScheme.primary,

        decoration: InputDecoration(

          errorText:
          widget.errorText,

          /// =========================
          /// BACKGROUND
          /// =========================

          filled: true,

          fillColor:

          isDisabled

              ? (isDark

              ? const Color(0xFF1B2435)

              : Colors.grey
              .withOpacity(.08))

              : (isDark

              ? const Color(0xFF172033)

              : Colors.white),

          /// =========================
          /// BORDER
          /// =========================

          border:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(18),

            borderSide:
            BorderSide.none,
          ),

          /// NORMAL BORDER

          enabledBorder:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(18),

            borderSide:
            BorderSide(

              color: isDark

                  ? const Color(0xFF243041)

                  : Colors.grey.shade300,
            ),
          ),

          /// FOCUS BORDER

          focusedBorder:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(18),

            borderSide:
            BorderSide(

              color:
              theme.colorScheme.primary,

              width: 1.5,
            ),
          ),

          /// ERROR BORDER

          errorBorder:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(18),

            borderSide:
            const BorderSide(

              color: Colors.red,

              width: 1.2,
            ),
          ),

          /// FOCUSED ERROR

          focusedErrorBorder:
          OutlineInputBorder(

            borderRadius:
            BorderRadius.circular(18),

            borderSide:
            const BorderSide(

              color: Colors.red,

              width: 1.5,
            ),
          ),

          counterText:
          widget.hideCounter

              ? ""

              : null,

          /// =========================
          /// PREFIX ICON
          /// =========================

          prefixIcon:
          widget.prefixIcon != null

              ? Icon(

            widget.prefixIcon,

            size: 20,

            color: isDark

                ? const Color(0xFF94A3B8)

                : Colors.grey.shade600,
          )

              : null,

          /// =========================
          /// SUFFIX ICON
          /// =========================

          suffixIcon:

          widget.isPassword

              ? IconButton(

            icon: Icon(

              _hiddenPassword

                  ? Icons.visibility_off

                  : Icons.visibility,

              color: isDark

                  ? const Color(0xFF94A3B8)

                  : Colors.grey.shade600,
            ),


            onPressed: () {

              setState(() {

                _hiddenPassword =
                !_hiddenPassword;
              });
            },
          )

              : widget.suffixIcon != null

              ? IconButton(

            onPressed:
            widget.onTap,

            icon: Icon(

              widget.suffixIcon,

              color: isDark

                  ? const Color(0xFF94A3B8)

                  : Colors.grey.shade600,
            ),
          )

              : null,

          /// =========================
          /// PADDING
          /// =========================

          contentPadding:
          const EdgeInsets.symmetric(

            horizontal: 16,

            vertical: 14,
          ),

          /// =========================
          /// TEXTS
          /// =========================

          hintText:
          widget.hintText,

          labelText:
          widget.labelText
              ?? widget.hintText,

          hintStyle:
          theme.textTheme.bodyMedium
              ?.copyWith(

            color: isDark

                ? const Color(0xFF64748B)

                : Colors.grey.shade500,
          ),

          labelStyle:
          theme.textTheme.bodyMedium
              ?.copyWith(

            color:

            widget.enabled == false

                ? theme.disabledColor

                : (isDark

                ? const Color(0xFFCBD5E1)

                : const Color(0xFF4B5563)),
          ),
        ),
      ),
    );
  }
}