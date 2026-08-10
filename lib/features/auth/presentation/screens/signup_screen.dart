import 'package:flutter/material.dart';
import 'package:y_to_worry_join/features/auth/presentation/screens/profile_completion_screen.dart';

import '../../../../core/utils/app_size.dart';
import '../../../../core/utils/validators.dart';
import '../../../../routes/app_route.dart';
import '../../../../widgets/app_message.dart';
import '../../../../widgets/primary_button.dart';
import '../../data/models/signup_request_model.dart';
import '../widgets/signup_footer.dart';
import '../widgets/signup_form.dart';
import '../widgets/signup_header.dart';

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

  late final SignupRequestModel signupData;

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
  void initState() {
    super.initState();

    signupData = SignupRequestModel();
  }

  Future<void> _continue() async {
    FocusScope.of(context).unfocus();

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    setState(() {
      nameError = Validators.name(name);
      emailError = Validators.email(email);
      passwordError = Validators.password(password);

      confirmPasswordError = Validators.confirmPassword(
        password: password,
        confirmPassword: confirmPassword,
      );
    });

    if (nameError != null ||
        emailError != null ||
        passwordError != null ||
        confirmPasswordError != null) {
      return;
    }

    signupData.fullName = name;
    signupData.email = email;
    signupData.password = password;

    signupData
      ..fullName = name
      ..email = email
      ..password = password;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProfileCompletionScreen(
          signupData: signupData,
        ),
      ),
    );
  }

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

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              AppSize.w(24),
              0,
              AppSize.w(24),
              MediaQuery.of(context).viewInsets.bottom + AppSize.h(24),
            ),
            child: AutofillGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: AppSize.h(40)),

                  const SignupHeader(),

                  SizedBox(height: AppSize.h(32)),

                  SignupForm(
                    nameController: nameController,
                    emailController: emailController,
                    passwordController: passwordController,
                    confirmPasswordController: confirmPasswordController,

                    nameFocus: nameFocus,
                    emailFocus: emailFocus,
                    passwordFocus: passwordFocus,
                    confirmPasswordFocus: confirmPasswordFocus,

                    nameError: nameError,
                    emailError: emailError,
                    passwordError: passwordError,
                    confirmPasswordError: confirmPasswordError,

                    onNameChanged: (_) {
                      if (nameError != null) {
                        setState(() {
                          nameError = null;
                        });
                      }
                    },

                    onEmailChanged: (_) {
                      if (emailError != null) {
                        setState(() {
                          emailError = null;
                        });
                      }
                    },

                    onPasswordChanged: (_) {
                      if (passwordError != null) {
                        setState(() {
                          passwordError = null;
                        });
                      }
                    },

                    onConfirmPasswordChanged: (_) {
                      if (confirmPasswordError != null) {
                        setState(() {
                          confirmPasswordError = null;
                        });
                      }
                    },

                    onSubmitted: _continue,
                  ),

                  SizedBox(height: AppSize.h(32)),

                  PrimaryButton(
                    text: "Continue",
                    isLoading: isLoading,
                    trailing: const Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                    ),
                    onPressed: _continue,
                  ),

                  SizedBox(height: AppSize.h(28)),

                  SignupFooter(
                    onLoginTap: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    },
                    onTermsTap: () {
                      // TODO
                    },
                    onPrivacyTap: () {
                      // TODO
                    },
                  ),

                  SizedBox(height: AppSize.h(24)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
