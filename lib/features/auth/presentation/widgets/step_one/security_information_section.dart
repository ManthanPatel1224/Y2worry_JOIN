import 'package:flutter/material.dart';
import 'package:y_to_worry_join/features/auth/presentation/widgets/step_one/password_strength_indicator.dart';

import '../../../../../../widgets/custom_text_field.dart';

class SecurityInformationSection extends StatelessWidget {
  const SecurityInformationSection({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          controller: passwordController,
          title: "Password",
          hintText: "Create password",
          isRequired: true,
          isPassword: true,
          textInputAction: TextInputAction.next,
          onChanged: (_) {
            (context as Element).markNeedsBuild();
          },
        ),

        PasswordStrengthIndicator(password: passwordController.text),

        const SizedBox(height: 18),

        CustomTextField(
          controller: confirmPasswordController,
          title: "Confirm Password",
          hintText: "Re-enter password",
          isRequired: true,
          isPassword: true,
          textInputAction: TextInputAction.done,
        ),

        const SizedBox(height: 12),

        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Password must contain at least 8 characters, one uppercase letter, one lowercase letter, one number and one special character.",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}
