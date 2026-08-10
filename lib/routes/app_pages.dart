import 'package:flutter/material.dart';

import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/profile_completion_screen.dart';
import '../features/auth/presentation/screens/signup_screen.dart';
import '../features/auth/presentation/widgets/step_one/personal_information_section.dart';
import '../features/intro/screens/intro_screen.dart';
import '../features/main/screens/main_screen.dart';
import '../features/splash/screens/splash_screen.dart';
import 'app_route.dart';

class AppPages {
  static Map<String, WidgetBuilder> routes = {
    AppRoutes.main: (_) => const MainScreen(),

    AppRoutes.splash: (_) => const SplashScreen(),

    AppRoutes.intro: (_) => const IntroScreen(),

    AppRoutes.login: (_) => const LoginScreen(),

    AppRoutes.signup: (_) => const SignupScreen(),
  };
}
