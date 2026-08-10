import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../widgets/custom_text_field.dart';
import '../custom_dropdown_field.dart';

class ProfessionalInformationSection extends StatelessWidget {
  const ProfessionalInformationSection({
    super.key,

    // --------------------------------------------------
    // Selected Values
    // --------------------------------------------------
    required this.category,
    required this.workType,
    required this.selectedConsultationModes,

    // --------------------------------------------------
    // Dropdown Items
    // --------------------------------------------------
    required this.categoryItems,
    required this.workTypeItems,

    // --------------------------------------------------
    // Controllers
    // --------------------------------------------------
    required this.professionalTitleController,
    required this.yearsOfExperienceController,
    required this.qualificationController,
    required this.registrationNumberController,
    required this.officeNameController,
    required this.consultationFeeController,
    required this.followUpFeeController,
    required this.emergencyFeeController,

    // --------------------------------------------------
    // Focus Nodes
    // --------------------------------------------------
    required this.professionalTitleFocusNode,
    required this.yearsOfExperienceFocusNode,
    required this.qualificationFocusNode,
    required this.registrationNumberFocusNode,
    required this.officeNameFocusNode,
    required this.consultationFeeFocusNode,
    required this.followUpFeeFocusNode,
    required this.emergencyFeeFocusNode,

    // --------------------------------------------------
    // Dropdown Callbacks
    // --------------------------------------------------
    required this.onCategoryChanged,
    required this.onWorkTypeChanged,
    required this.onConsultationModesChanged,

    // --------------------------------------------------
    // Text Field Callbacks
    // --------------------------------------------------
    this.onProfessionalTitleChanged,
    this.onYearsOfExperienceChanged,
    this.onQualificationChanged,
    this.onRegistrationNumberChanged,
    this.onOfficeNameChanged,
    this.onConsultationFeeChanged,
    this.onFollowUpFeeChanged,
    this.onEmergencyFeeChanged,

    // --------------------------------------------------
    // Errors
    // --------------------------------------------------
    this.categoryError,
    this.workTypeError,
    this.professionalTitleError,
    this.yearsOfExperienceError,
    this.qualificationError,
    this.registrationNumberError,
    this.officeNameError,
    this.consultationModeError,
    this.consultationFeeError,
    this.followUpFeeError,
    this.emergencyFeeError,
  });

  // ==================================================
  // Selected Values
  // ==================================================

  final String? category;
  final String? workType;

  final List<String> selectedConsultationModes;

  // ==================================================
  // Dropdown Items
  // ==================================================

  final List<DropdownMenuItem<String>> categoryItems;
  final List<DropdownMenuItem<String>> workTypeItems;

  // ==================================================
  // Controllers
  // ==================================================

  final TextEditingController professionalTitleController;
  final TextEditingController yearsOfExperienceController;
  final TextEditingController qualificationController;
  final TextEditingController registrationNumberController;
  final TextEditingController officeNameController;
  final TextEditingController consultationFeeController;
  final TextEditingController followUpFeeController;
  final TextEditingController emergencyFeeController;

  // ==================================================
  // Focus Nodes
  // ==================================================

  final FocusNode professionalTitleFocusNode;
  final FocusNode yearsOfExperienceFocusNode;
  final FocusNode qualificationFocusNode;
  final FocusNode registrationNumberFocusNode;
  final FocusNode officeNameFocusNode;
  final FocusNode consultationFeeFocusNode;
  final FocusNode followUpFeeFocusNode;
  final FocusNode emergencyFeeFocusNode;

  // ==================================================
  // Dropdown Callbacks
  // ==================================================

  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String?> onWorkTypeChanged;
  final ValueChanged<List<String>> onConsultationModesChanged;

  // ==================================================
  // Text Field Callbacks
  // ==================================================

  final ValueChanged<String>? onProfessionalTitleChanged;
  final ValueChanged<String>? onYearsOfExperienceChanged;
  final ValueChanged<String>? onQualificationChanged;
  final ValueChanged<String>? onRegistrationNumberChanged;
  final ValueChanged<String>? onOfficeNameChanged;
  final ValueChanged<String>? onConsultationFeeChanged;
  final ValueChanged<String>? onFollowUpFeeChanged;
  final ValueChanged<String>? onEmergencyFeeChanged;

  // ==================================================
  // Errors
  // ==================================================

  final String? categoryError;
  final String? workTypeError;
  final String? professionalTitleError;
  final String? yearsOfExperienceError;
  final String? qualificationError;
  final String? registrationNumberError;
  final String? officeNameError;
  final String? consultationModeError;
  final String? consultationFeeError;
  final String? followUpFeeError;
  final String? emergencyFeeError;

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ==================================================
        // Category + Work Type
        // ==================================================
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomDropdownField<String>(
                title: 'Category',
                hintText: 'Select category',
                value: category,
                isRequired: true,
                errorText: categoryError,
                items: categoryItems,
                onChanged: onCategoryChanged,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: CustomDropdownField<String>(
                title: 'Work Type',
                hintText: 'Select work type',
                value: workType,
                errorText: workTypeError,
                items: workTypeItems,
                onChanged: onWorkTypeChanged,
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Professional Title
        // ==================================================
        CustomTextField(
          controller: professionalTitleController,
          focusNode: professionalTitleFocusNode,
          nextFocusNode: yearsOfExperienceFocusNode,
          title: 'Professional Title',
          hintText: 'e.g. Dr., Advocate, CA',
          isRequired: true,
          textInputAction: TextInputAction.next,
          textCapitalization: TextCapitalization.words,
          errorText: professionalTitleError,
          maxLength: 100,
          onChanged: onProfessionalTitleChanged,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Years of Experience
        // ==================================================
        CustomTextField(
          controller: yearsOfExperienceController,
          focusNode: yearsOfExperienceFocusNode,
          nextFocusNode: qualificationFocusNode,
          title: 'Years of Experience',
          hintText: 'e.g. 5',
          isRequired: true,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          errorText: yearsOfExperienceError,
          maxLength: 2,
          onChanged: onYearsOfExperienceChanged,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Qualification
        // ==================================================
        CustomTextField(
          controller: qualificationController,
          focusNode: qualificationFocusNode,
          nextFocusNode: registrationNumberFocusNode,
          title: 'Qualification',
          hintText: 'MBBS, MD, CA, LLB, etc.',
          isRequired: true,
          textInputAction: TextInputAction.next,
          textCapitalization: TextCapitalization.words,
          errorText: qualificationError,
          maxLength: 150,
          onChanged: onQualificationChanged,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Registration / License Number
        // ==================================================
        CustomTextField(
          controller: registrationNumberController,
          focusNode: registrationNumberFocusNode,
          nextFocusNode: officeNameFocusNode,
          title: 'Registration / License Number',
          hintText: 'e.g. MCI-12345',
          isRequired: true,
          textInputAction: TextInputAction.next,
          errorText: registrationNumberError,
          textCapitalization: TextCapitalization.characters,
          maxLength: 50,
          onChanged: onRegistrationNumberChanged,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Clinic / Office Name
        // ==================================================
        CustomTextField(
          controller: officeNameController,
          focusNode: officeNameFocusNode,
          nextFocusNode: consultationFeeFocusNode,
          title: 'Clinic / Office Name',
          hintText: 'Enter clinic or office name',
          textInputAction: TextInputAction.next,
          textCapitalization: TextCapitalization.words,
          errorText: officeNameError,
          maxLength: 150,
          onChanged: onOfficeNameChanged,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Consultation Mode
        // ==================================================
        _ConsultationModeSelector(
          selectedModes: selectedConsultationModes,
          errorText: consultationModeError,
          onChanged: onConsultationModesChanged,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Consultation Fee
        // ==================================================
        CustomTextField(
          controller: consultationFeeController,
          focusNode: consultationFeeFocusNode,
          nextFocusNode: followUpFeeFocusNode,
          title: 'Consultation Fee',
          hintText: 'Enter consultation fee',
          isRequired: true,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          textInputAction: TextInputAction.next,
          errorText: consultationFeeError,
          prefixIcon: const Icon(
            Icons.currency_rupee_rounded,
            color: AppColors.primary,
          ),
          onChanged: onConsultationFeeChanged,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Follow-up Fee
        // ==================================================
        CustomTextField(
          controller: followUpFeeController,
          focusNode: followUpFeeFocusNode,
          nextFocusNode: emergencyFeeFocusNode,
          title: 'Follow-up Fee',
          hintText: 'Enter follow-up fee',
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          textInputAction: TextInputAction.next,
          errorText: followUpFeeError,
          prefixIcon: const Icon(
            Icons.currency_rupee_rounded,
            color: AppColors.primary,
          ),
          onChanged: onFollowUpFeeChanged,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Emergency Charges
        // ==================================================
        CustomTextField(
          controller: emergencyFeeController,
          focusNode: emergencyFeeFocusNode,
          title: 'Emergency Charges',
          hintText: 'Enter emergency charges',
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          textInputAction: TextInputAction.done,
          errorText: emergencyFeeError,
          prefixIcon: const Icon(
            Icons.currency_rupee_rounded,
            color: AppColors.primary,
          ),
          onChanged: onEmergencyFeeChanged,
        ),
      ],
    );
  }
}

// ======================================================
// Consultation Mode Selector
// ======================================================

class _ConsultationModeSelector extends StatelessWidget {
  const _ConsultationModeSelector({
    required this.selectedModes,
    required this.onChanged,
    this.errorText,
  });

  final List<String> selectedModes;
  final ValueChanged<List<String>> onChanged;
  final String? errorText;

  static const List<String> modes = [
    'In-person',
    'Online (Video/Audio)',
    'Chat',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final hasError =
        errorText != null && errorText!.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Consultation Mode',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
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

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: modes.map((mode) {
            final isSelected =
            selectedModes.contains(mode);

            return _ConsultationModeChip(
              label: mode,
              selected: isSelected,
              hasError: hasError,
              onTap: () {
                final updated =
                List<String>.from(selectedModes);

                if (isSelected) {
                  updated.remove(mode);
                } else {
                  updated.add(mode);
                }

                onChanged(updated);
              },
            );
          }).toList(),
        ),

        if (hasError) ...[
          const SizedBox(height: 6),
          Text(
            errorText!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.error,
              height: 1.3,
            ),
          ),
        ],
      ],
    );
  }
}

// ======================================================
// Consultation Mode Chip
// ======================================================

class _ConsultationModeChip extends StatelessWidget {
  const _ConsultationModeChip({
    required this.label,
    required this.selected,
    required this.hasError,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool hasError;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final borderColor = selected
        ? AppColors.primary
        : hasError
        ? AppColors.error
        : AppColors.border;

    final backgroundColor = selected
        ? AppColors.primary.withOpacity(.08)
        : theme.colorScheme.surface;

    final textColor = selected
        ? AppColors.primary
        : theme.colorScheme.onSurface;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 11,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: borderColor,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected
                      ? AppColors.primary
                      : Colors.transparent,
                  border: Border.all(
                    color: selected
                        ? AppColors.primary
                        : theme.colorScheme.onSurfaceVariant,
                    width: 1.5,
                  ),
                ),
                child: selected
                    ? const Icon(
                  Icons.check_rounded,
                  size: 13,
                  color: Colors.white,
                )
                    : null,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: textColor,
                  fontWeight: selected
                      ? FontWeight.w600
                      : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}