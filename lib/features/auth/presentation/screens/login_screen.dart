import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_size.dart';
import '../../../../routes/app_route.dart';
import '../../../../widgets/app_toast.dart';
import '../../../../widgets/custom_text_field.dart';
import '../../../../widgets/primary_button.dart';
import '../../../../widgets/social_button.dart';
import '../controller/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();

  String? emailError;
  String? passwordError;

  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    setState(() {
      emailError = null;
      passwordError = null;

      if (email.isEmpty) {
        emailError = "Email is required";
      } else if (!RegExp(
        r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$',
      ).hasMatch(email)) {
        emailError = "Enter a valid email";
      }

      if (password.isEmpty) {
        passwordError = "Password is required";
      }
    });

    if (emailError != null || passwordError != null) {
      return;
    }

    final authController = context.read<AuthController>();

    final success = await authController.login(
      email: email,
      password: password,
    );

    if (!mounted) return;

    if (success) {
      AppToast.show(
        context,
        message: "Login Successful",
      );

      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.main,
            (route) => false,
      );
    } else {
      AppToast.show(
        context,
        message:
        authController.error ?? "Something went wrong",
        isError: true,
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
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
              bottom:
              MediaQuery.of(context).viewInsets.bottom,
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
                  "Login your account",
                  style: TextStyle(
                    fontSize: AppSize.sp(26),
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2572BC),
                  ),
                ),

                SizedBox(height: AppSize.h(8)),

                Text(
                  "Login to continue",
                  style: TextStyle(
                    fontSize: AppSize.sp(14),
                    color: Colors.grey,
                  ),
                ),

                SizedBox(height: AppSize.h(32)),

                CustomTextField(
                  hintText: "Email",
                  controller: emailController,
                  prefixIcon: Icons.email_outlined,
                  keyboardType:
                  TextInputType.emailAddress,
                  focusNode: emailFocus,
                  errorText: emailError,
                  textInputAction:
                  TextInputAction.next,
                  onChanged: (_) {
                    if (emailError != null) {
                      setState(() {
                        emailError = null;
                      });
                    }
                  },
                  onFieldSubmitted: (_) {
                    FocusScope.of(context)
                        .requestFocus(passwordFocus);
                  },
                ),

                CustomTextField(
                  hintText: "Password",
                  controller: passwordController,
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  focusNode: passwordFocus,
                  errorText: passwordError,
                  textInputAction:
                  TextInputAction.done,
                  onChanged: (_) {
                    if (passwordError != null) {
                      setState(() {
                        passwordError = null;
                      });
                    }
                  },
                  onFieldSubmitted: (_) => _login(),
                ),

                SizedBox(height: AppSize.h(26)),

                Consumer<AuthController>(
                  builder: (
                      context,
                      controller,
                      child,
                      ) {
                    return PrimaryButton(
                      text: "Login",
                      isLoading:
                      controller.isLoading,
                      onTap: controller.isLoading
                          ? null
                          : _login,
                    );
                  },
                ),

                SizedBox(height: AppSize.h(22)),

                Row(
                  children: [
                    const Expanded(
                      child: Divider(),
                    ),
                    Padding(
                      padding:
                      EdgeInsets.symmetric(
                        horizontal:
                        AppSize.w(10),
                      ),
                      child: Text(
                        "or sign in with",
                        style: TextStyle(
                          fontSize:
                          AppSize.sp(13),
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Divider(),
                    ),
                  ],
                ),

                SizedBox(height: AppSize.h(22)),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceEvenly,
                  children: [
                    SocialButton(
                      iconPath:
                      "assets/icons/facebook.png",
                      onTap: () {},
                    ),
                    SocialButton(
                      iconPath:
                      "assets/icons/google.png",
                      onTap: () {},
                    ),
                    SocialButton(
                      iconPath:
                      "assets/icons/apple.png",
                      onTap: () {},
                    ),
                  ],
                ),

                SizedBox(height: AppSize.h(26)),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(
                        fontSize:
                        AppSize.sp(13),
                        color: Colors.grey,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.signup,
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: const Color(
                            0xFF2572BC,
                          ),
                          fontSize:
                          AppSize.sp(13),
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: AppSize.h(24)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}