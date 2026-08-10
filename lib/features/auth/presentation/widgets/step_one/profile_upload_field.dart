import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/app_size.dart';

class ProfileUploadField extends StatelessWidget {
  const ProfileUploadField({
    super.key,
    this.file,
    this.fileName,
    required this.onTap,
    this.errorText,
  });

  final File? file;
  final String? fileName;
  final VoidCallback onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final bool hasFile = file != null;

    final bool hasError = errorText != null && errorText!.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --------------------------------------------------
        // Title
        // --------------------------------------------------
        Text(
          'Profile Photo',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),

        SizedBox(height: AppSize.h(8)),

        // --------------------------------------------------
        // Upload Field
        // --------------------------------------------------
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Ink(
            padding: EdgeInsets.all(AppSize.w(16)),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: hasError ? AppColors.error : AppColors.border,
                width: hasError ? 1.3 : 1,
              ),
            ),
            child: Row(
              children: [
                // --------------------------------------------------
                // Profile Preview
                // --------------------------------------------------
                Container(
                  width: AppSize.w(54),
                  height: AppSize.w(54),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: hasFile
                      ? Image.file(file!, fit: BoxFit.cover)
                      : const Icon(
                          Icons.cloud_upload_rounded,
                          color: AppColors.primary,
                          size: 30,
                        ),
                ),

                SizedBox(width: AppSize.w(16)),

                // --------------------------------------------------
                // File Information
                // --------------------------------------------------
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hasFile
                            ? (fileName ??
                                  file!.path.split(Platform.pathSeparator).last)
                            : 'Choose Profile Photo',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),

                      SizedBox(height: AppSize.h(4)),

                      Text(
                        hasFile
                            ? 'Tap to change profile photo'
                            : 'JPG, JPEG or PNG (Max 5 MB)',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: AppSize.w(8)),

                // --------------------------------------------------
                // Action Icon
                // --------------------------------------------------
                Icon(
                  hasFile
                      ? Icons.edit_rounded
                      : Icons.arrow_forward_ios_rounded,
                  size: hasFile ? 20 : 16,
                  color: hasError ? AppColors.error : AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ),

        // --------------------------------------------------
        // Validation Error
        // --------------------------------------------------
        if (hasError) ...[
          SizedBox(height: AppSize.h(6)),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 16,
                color: AppColors.error,
              ),

              SizedBox(width: AppSize.w(5)),

              Expanded(
                child: Text(
                  errorText!.trim(),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.w400,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
