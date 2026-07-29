import 'package:flutter/material.dart';

import '../core/constants/app_spacing.dart';
import '../core/utils/app_size.dart';


class AppSearchBar extends StatelessWidget {
  const AppSearchBar({
    super.key,
    this.controller,
    this.focusNode,
    this.hintText = 'Search...',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.enabled = true,
    this.autofocus = false,
    this.showClearButton = true,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;

  final String hintText;

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;

  final bool enabled;
  final bool autofocus;
  final bool showClearButton;

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      autofocus: autofocus,

      textInputAction: TextInputAction.search,

      onChanged: onChanged,
      onSubmitted: onSubmitted,

      decoration: InputDecoration(
        hintText: hintText,

        prefixIcon: const Icon(
          Icons.search_rounded,
        ),

        suffixIcon: showClearButton &&
            controller != null &&
            controller!.text.isNotEmpty
            ? IconButton(
          onPressed: () {
            controller!.clear();
            onClear?.call();
          },
          icon: const Icon(
            Icons.close_rounded,
          ),
        )
            : null,

        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSize.w(AppSpacing.md),
          vertical: AppSize.h(AppSpacing.sm),
        ),
      ),
    );
  }
}