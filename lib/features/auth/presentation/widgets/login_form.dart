import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/app_size.dart';
import '../../../../widgets/custom_text_field.dart';
import '../../../../widgets/primary_button.dart';
import '../viewmodels/auth_viewModel.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.emailFocus,
    required this.passwordFocus,
    required this.emailError,
    required this.passwordError,
    required this.onLogin,
    required this.onEmailChanged,
    required this.onPasswordChanged,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;

  final FocusNode emailFocus;
  final FocusNode passwordFocus;

  final String? emailError;
  final String? passwordError;

  final VoidCallback onLogin;

  final ValueChanged<String> onEmailChanged;
  final ValueChanged<String> onPasswordChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextField(
          hintText: "Email",
          labelText: "Email",
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          focusNode: emailFocus,
          nextFocusNode: passwordFocus,
          autofillHints: const [AutofillHints.email],
          errorText: emailError,
          textCapitalization: TextCapitalization.none,
          textInputAction: TextInputAction.next,
          prefixIcon: const Icon(Icons.email_outlined),
          onChanged: onEmailChanged,
        ),

        SizedBox(height: AppSize.h(AppSpacing.md)),

        CustomTextField(
          hintText: "Password",
          labelText: "Password",
          controller: passwordController,
          focusNode: passwordFocus,
          isPassword: true,
          textCapitalization: TextCapitalization.none,
          errorText: passwordError,
          autofillHints: const [AutofillHints.password],
          textInputAction: TextInputAction.done,
          prefixIcon: const Icon(Icons.lock_outline),
          onChanged: onPasswordChanged,
          onSubmitted: (_) => onLogin(),
        ),

        SizedBox(height: AppSize.h(AppSpacing.xl)),

        Consumer<AuthViewModel>(
          builder: (context, controller, _) {
            return PrimaryButton(
              text: "Login",
              textColor: Colors.white,
              isLoading: controller.isLoading,
              onPressed: controller.isLoading ? null : onLogin,
            );
          },
        ),
      ],
    );
  }
}
