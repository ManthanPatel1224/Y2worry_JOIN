import 'package:flutter/material.dart';

import '../../../../core/utils/app_size.dart';
import '../../../../routes/app_route.dart';
import '../../../../widgets/custom_text_field.dart';
import '../../../../widgets/primary_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final nameFocus = FocusNode();
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();
  final confirmPasswordFocus = FocusNode();

  String? nameError;
  String? emailError;
  String? passwordError;
  String? confirmPasswordError;

  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    nameFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();

    super.dispose();
  }

  Future<void> _validateAndNext() async {
    if (isLoading) return;

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword =
    confirmPasswordController.text.trim();

    setState(() {
      nameError = null;
      emailError = null;
      passwordError = null;
      confirmPasswordError = null;

      if (name.isEmpty) {
        nameError = "Full name is required";
      }

      if (email.isEmpty) {
        emailError = "Email is required";
      } else if (!email.contains("@")) {
        emailError = "Enter valid email";
      }

      if (password.isEmpty) {
        passwordError = "Password is required";
      } else if (password.length < 8) {
        passwordError =
        "Password must be at least 8 characters";
      }

      if (confirmPassword.isEmpty) {
        confirmPasswordError =
        "Confirm password is required";
      } else if (confirmPassword != password) {
        confirmPasswordError =
        "Passwords do not match";
      }
    });

    if (nameError != null ||
        emailError != null ||
        passwordError != null ||
        confirmPasswordError != null) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    setState(() {
      isLoading = false;
    });

    if (!mounted) return;

    Navigator.pushNamed(
      context,
      AppRoutes.profileCompletion,
      arguments: {
        "name": name,
        "email": email,
        "password": password,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: AppSize.w(24),
              right: AppSize.w(24),
              bottom: MediaQuery.of(context)
                  .viewInsets
                  .bottom,
            ),
            child: Column(
              children: [
                SizedBox(height: AppSize.h(40)),

                Image.asset(
                  "assets/logo/logo.png",
                  width: AppSize.w(80),
                ),

                SizedBox(height: AppSize.h(12)),

                Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: AppSize.sp(26),
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),

                SizedBox(height: AppSize.h(6)),

                Text(
                  "Join YToWorry Professional",
                  style: TextStyle(
                    fontSize: AppSize.sp(14),
                    color: theme
                        .textTheme
                        .bodySmall
                        ?.color,
                  ),
                ),

                SizedBox(height: AppSize.h(30)),

                /// NAME
                CustomTextField(
                  hintText: "Full Name *",
                  controller: nameController,
                  // prefixIcon: Icons.person_outline,
                  focusNode: nameFocus,
                  errorText: nameError,
                  textInputAction:
                  TextInputAction.next,
                  onChanged: (_) {
                    setState(() {
                      nameError = null;
                    });
                  },
                  // onFieldSubmitted: (_) {
                  //   FocusScope.of(context)
                  //       .requestFocus(emailFocus);
                  // },
                ),

                /// EMAIL
                CustomTextField(
                  hintText: "Email *",
                  controller: emailController,
                  // prefixIcon:
                  // Icons.email_outlined,
                  keyboardType:
                  TextInputType.emailAddress,
                  focusNode: emailFocus,
                  errorText: emailError,
                  textInputAction:
                  TextInputAction.next,
                  onChanged: (_) {
                    setState(() {
                      emailError = null;
                    });
                  },
                  // onFieldSubmitted: (_) {
                  //   FocusScope.of(context)
                  //       .requestFocus(
                  //       passwordFocus);
                  // },
                ),

                /// PASSWORD
                CustomTextField(
                  hintText: "Password *",
                  controller:
                  passwordController,
                  // prefixIcon:
                  // Icons.lock_outline,
                  isPassword: true,
                  focusNode: passwordFocus,
                  errorText: passwordError,
                  textInputAction:
                  TextInputAction.next,
                  onChanged: (_) {
                    setState(() {
                      passwordError = null;
                    });
                  },
                  // onFieldSubmitted: (_) {
                  //   FocusScope.of(context)
                  //       .requestFocus(
                  //       confirmPasswordFocus);
                  // },
                ),

                /// CONFIRM PASSWORD
                CustomTextField(
                  hintText:
                  "Confirm Password *",
                  controller:
                  confirmPasswordController,
                  // prefixIcon:
                  // Icons.lock_outline,
                  isPassword: true,
                  focusNode:
                  confirmPasswordFocus,
                  errorText:
                  confirmPasswordError,
                  textInputAction:
                  TextInputAction.done,
                  onChanged: (_) {
                    setState(() {
                      confirmPasswordError =
                      null;
                    });
                  },
                  // onFieldSubmitted: (_) {
                  //   _validateAndNext();
                  // },
                ),

                SizedBox(height: AppSize.h(25)),

                PrimaryButton(
                  text: "Next",
                  isLoading: isLoading,
                  // onTap: _validateAndNext,
                ),

                SizedBox(height: AppSize.h(15)),
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(
                        fontSize:
                        AppSize.sp(13),
                        color: theme
                            .textTheme
                            .bodySmall
                            ?.color,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator
                            .pushReplacementNamed(
                          context,
                          AppRoutes.login,
                        );
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: theme
                              .colorScheme
                              .primary,
                          fontSize:
                          AppSize.sp(13),
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: AppSize.h(25)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}