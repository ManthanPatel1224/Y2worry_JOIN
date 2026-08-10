import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../../../widgets/custom_text_field.dart';
import '../custom_dropdown_field.dart';
import '../date_picker_field.dart';
import '../step_one/profile_upload_field.dart';

class PersonalInformationSection extends StatelessWidget {
  const PersonalInformationSection({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.dateOfBirthController,
    required this.gender,
    required this.onGenderChanged,
    required this.onProfileTap,
    required this.phoneFocusNode,
    required this.dobFocusNode,
    this.profileError,
    this.phoneError,
    this.genderError,
    this.dateOfBirthError,
    this.countryCode = '+91',
    this.profileFile,
    this.profileFileName,
    this.onPhoneChanged,
    this.onDateOfBirthChanged,
  });

  // ==================================================
  // Controllers
  // ==================================================

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController dateOfBirthController;

  // ==================================================
  // Focus Nodes
  // ==================================================

  final FocusNode phoneFocusNode;
  final FocusNode dobFocusNode;

  // ==================================================
  // Values
  // ==================================================

  final String? gender;
  final String countryCode;

  final File? profileFile;
  final String? profileFileName;

  // ==================================================
  // Errors
  // ==================================================

  final String? profileError;
  final String? phoneError;
  final String? genderError;
  final String? dateOfBirthError;

  // ==================================================
  // Callbacks
  // ==================================================

  final ValueChanged<String?> onGenderChanged;
  final ValueChanged<String>? onPhoneChanged;
  final VoidCallback onProfileTap;
  final ValueChanged<DateTime>? onDateOfBirthChanged;

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ==================================================
        // Profile Photo
        // ==================================================

        ProfileUploadField(
          file: profileFile,
          fileName: profileFileName,
          errorText: profileError,
          onTap: onProfileTap,
        ),

        const SizedBox(height: 24),

        // ==================================================
        // Full Name
        // ==================================================

        CustomTextField(
          controller: nameController,
          title: 'Full Name',
          hintText: 'Full name',
          isRequired: true,
          readOnly: true,
          textCapitalization: TextCapitalization.words,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Email
        // ==================================================

        CustomTextField(
          controller: emailController,
          title: 'Email Address',
          hintText: 'Email address',
          keyboardType: TextInputType.emailAddress,
          isRequired: true,
          readOnly: true,
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Phone Number
        // ==================================================

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --------------------------------------------------
            // Country Code
            // --------------------------------------------------

            Expanded(
              flex: 3,
              child: CustomDropdownField<String>(
                title: 'Code',
                value: countryCode,
                onChanged: (_) {},
                items: const [
                  DropdownMenuItem(
                    value: '+91',
                    child: Text('+91'),
                  ),
                  DropdownMenuItem(
                    value: '+1',
                    child: Text('+1'),
                  ),
                  DropdownMenuItem(
                    value: '+44',
                    child: Text('+44'),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 14),

            // --------------------------------------------------
            // Mobile Number
            // --------------------------------------------------

            Expanded(
              flex: 7,
              child: CustomTextField(
                controller: phoneController,

                // Focus
                focusNode: phoneFocusNode,
                nextFocusNode: dobFocusNode,

                title: 'Mobile Number',
                hintText: '9876543210',

                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,

                isRequired: true,
                maxLength: 10,

                errorText: phoneError,

                onChanged: onPhoneChanged,
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Gender
        // ==================================================

        CustomDropdownField<String>(
          title: 'Gender',
          hintText: 'Select gender',
          value: gender,
          isRequired: true,
          errorText: genderError,
          onChanged: onGenderChanged,
          items: const [
            DropdownMenuItem(
              value: 'Male',
              child: Text('Male'),
            ),
            DropdownMenuItem(
              value: 'Female',
              child: Text('Female'),
            ),
            DropdownMenuItem(
              value: 'Other',
              child: Text('Other'),
            ),
          ],
        ),

        const SizedBox(height: 18),

        // ==================================================
        // Date of Birth
        // ==================================================

        DatePickerField(
          controller: dateOfBirthController,

          // Focus
          focusNode: dobFocusNode,

          title: 'Date of Birth',
          hintText: 'Select date of birth',

          isRequired: true,
          errorText: dateOfBirthError,

          onChanged: onDateOfBirthChanged,
        ),
      ],
    );
  }
}