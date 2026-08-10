import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_size.dart';
import '../../../../core/utils/validators.dart';
import '../../../../routes/app_route.dart';
import '../../../../widgets/app_message.dart';
import '../viewmodels/auth_viewModel.dart';
import '../widgets/login_footer.dart';
import '../widgets/login_form.dart';
import '../widgets/login_header.dart';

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
    final password = passwordController.text;

    setState(() {
      emailError = Validators.email(email);
      passwordError = Validators.password(password);
    });

    if (emailError != null || passwordError != null) {
      return;
    }

    final authViewModel = context.read<AuthViewModel>();

    final success = await authViewModel.login(email: email, password: password);

    if (!mounted) return;

    if (success) {
      AppMessage.success(context, "Login successful");

      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.main,
        (route) => false,
      );
    } else {
      AppMessage.error(context, authViewModel.error ?? "Something went wrong");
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
                  SizedBox(height: AppSize.h(44)),

                  const LoginHeader(),

                  SizedBox(height: AppSize.h(30)),

                  LoginForm(
                    emailController: emailController,
                    passwordController: passwordController,
                    emailFocus: emailFocus,
                    passwordFocus: passwordFocus,
                    emailError: emailError,
                    passwordError: passwordError,
                    onLogin: _login,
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
                  ),

                  SizedBox(height: AppSize.h(24)),

                  const LoginFooter(),

                  SizedBox(height: AppSize.h(20)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
