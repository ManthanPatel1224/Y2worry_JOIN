import 'package:flutter/material.dart';

import '../../../../core/utils/validators.dart';
import '../../../../widgets/custom_text_field.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.nameFocus,
    required this.emailFocus,
    required this.passwordFocus,
    required this.confirmPasswordFocus,
    this.nameError,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,
    this.onNameChanged,
    this.onEmailChanged,
    this.onPasswordChanged,
    this.onConfirmPasswordChanged,
    this.onSubmitted,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  final FocusNode nameFocus;
  final FocusNode emailFocus;
  final FocusNode passwordFocus;
  final FocusNode confirmPasswordFocus;

  final String? nameError;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;

  final ValueChanged<String>? onNameChanged;
  final ValueChanged<String>? onEmailChanged;
  final ValueChanged<String>? onPasswordChanged;
  final ValueChanged<String>? onConfirmPasswordChanged;

  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          title: "Full Name",
          isRequired: true,
          controller: nameController,
          focusNode: nameFocus,
          nextFocusNode: emailFocus,
          hintText: "Enter your full name",
          textInputAction: TextInputAction.next,
          textCapitalization: TextCapitalization.words,
          maxLength: 100,
          errorText: nameError,
          autofillHints: const [AutofillHints.name],
          onChanged: onNameChanged,
        ),

        const SizedBox(height: 20),

        CustomTextField(
          title: "Email",
          isRequired: true,
          controller: emailController,
          focusNode: emailFocus,
          nextFocusNode: passwordFocus,
          hintText: "Enter your email",
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          maxLength: 150,
          errorText: emailError,
          autofillHints: const [AutofillHints.email],
          onChanged: onEmailChanged,
        ),

        const SizedBox(height: 20),

        CustomTextField(
          title: "Password",
          isRequired: true,
          controller: passwordController,
          focusNode: passwordFocus,
          nextFocusNode: confirmPasswordFocus,
          hintText: "Minimum 8 characters",
          isPassword: true,
          textInputAction: TextInputAction.next,
          errorText: passwordError,
          autofillHints: const [AutofillHints.newPassword],
          onChanged: onPasswordChanged,
        ),

        const SizedBox(height: 20),

        CustomTextField(
          title: "Confirm Password",
          isRequired: true,
          controller: confirmPasswordController,
          focusNode: confirmPasswordFocus,
          hintText: "Re-enter your password",
          isPassword: true,
          textInputAction: TextInputAction.done,
          errorText: confirmPasswordError,
          autofillHints: const [AutofillHints.newPassword],
          onChanged: onConfirmPasswordChanged,
          onSubmitted: (_) {
            onSubmitted?.call();
          },
        ),
      ],
    );
  }
}
