import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

class CustomDropdownField<T> extends StatelessWidget {
  const CustomDropdownField({
    super.key,
    required this.items,
    this.value,
    this.title,
    this.hintText,
    this.errorText,
    this.isRequired = false,
    this.enabled = true,
    this.onChanged,
  });

  // --------------------------------------------------
  // Dropdown Data
  // --------------------------------------------------

  final List<DropdownMenuItem<T>> items;
  final T? value;

  // --------------------------------------------------
  // Field Configuration
  // --------------------------------------------------

  final String? title;
  final String? hintText;
  final String? errorText;

  final bool isRequired;
  final bool enabled;

  // --------------------------------------------------
  // Callback
  // --------------------------------------------------

  final ValueChanged<T?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final bool hasError = errorText != null && errorText!.trim().isNotEmpty;

    final Color textColor = enabled
        ? theme.colorScheme.onSurface
        : theme.colorScheme.onSurface.withOpacity(.45);

    final Color hintColor = enabled
        ? theme.colorScheme.onSurfaceVariant
        : theme.colorScheme.onSurface.withOpacity(.40);

    final Color iconColor = enabled
        ? theme.colorScheme.onSurfaceVariant
        : theme.colorScheme.onSurface.withOpacity(.40);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --------------------------------------------------
        // Title
        // --------------------------------------------------
        if (title != null) ...[
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: title!,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (isRequired)
                  const TextSpan(
                    text: ' *',
                    style: TextStyle(
                      color: AppColors.error,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 8),
        ],

        // --------------------------------------------------
        // Dropdown
        // --------------------------------------------------
        DropdownButtonFormField<T>(
          value: value,
          items: items,
          onChanged: enabled ? onChanged : null,

          // Field should stay compact.
          isExpanded: true,
          isDense: true,

          // --------------------------------------------------
          // Open Menu
          // --------------------------------------------------
          dropdownColor: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
          elevation: 6,
          menuMaxHeight: 280,

          // Keep menu items easy to tap.
          itemHeight: 48,

          // --------------------------------------------------
          // Dropdown Icon
          // --------------------------------------------------
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 22,
            color: iconColor,
          ),

          // --------------------------------------------------
          // Selected Value
          // --------------------------------------------------
          style: theme.textTheme.bodyMedium?.copyWith(
            color: textColor,
            fontWeight: FontWeight.w500,
          ),

          // --------------------------------------------------
          // Decoration
          // --------------------------------------------------
          decoration: InputDecoration(
            hintText: hintText,
            errorText: errorText,

            filled: true,

            fillColor: enabled
                ? theme.colorScheme.surface
                : theme.colorScheme.onSurface.withOpacity(.035),

            // IMPORTANT:
            // Reduced from 15 → 11 to match CustomTextField.
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 11,
            ),

            // --------------------------------------------------
            // Normal Border
            // --------------------------------------------------
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: hasError ? AppColors.error : AppColors.border,
                width: 1,
              ),
            ),

            // --------------------------------------------------
            // Focused Border
            // --------------------------------------------------
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: hasError ? AppColors.error : AppColors.primary,
                width: 1.5,
              ),
            ),

            // --------------------------------------------------
            // Error Border
            // --------------------------------------------------
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.error, width: 1),
            ),

            // --------------------------------------------------
            // Focused Error Border
            // --------------------------------------------------
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.error, width: 1.5),
            ),

            // --------------------------------------------------
            // Disabled Border
            // --------------------------------------------------
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: theme.colorScheme.onSurface.withOpacity(.12),
                width: 1,
              ),
            ),

            // --------------------------------------------------
            // Hint
            // --------------------------------------------------
            hintStyle: theme.textTheme.bodyMedium?.copyWith(
              color: hintColor,
              fontWeight: FontWeight.w400,
            ),

            // --------------------------------------------------
            // Error
            // --------------------------------------------------
            errorStyle: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.error,
              fontWeight: FontWeight.w400,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }
}
