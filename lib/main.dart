import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app/app_wrapper.dart';
import 'core/di/injection.dart';
import 'core/network/services/network_provider.dart';
import 'core/network/services/network_service.dart';
import 'core/services/local_storage_service.dart';
import 'core/services/navigation_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';

import 'features/auth/data/repository/auth_repository.dart';
import 'features/auth/presentation/viewmodels/auth_viewModel.dart';

import 'features/intro/services/intro_service.dart';
import 'features/intro/viewmodels/intro_viewModel.dart';

import 'features/splash/services/splash_services.dart';
import 'features/splash/viewmodels/splash_viewModel.dart';

import 'routes/app_pages.dart';
import 'routes/app_route.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setupDependencies();

  await getIt<LocalStorageService>().init();

  runApp(
    MultiProvider(
      providers: [
        /// Theme
        ChangeNotifierProvider(
          create: (_) {
            print("✅ ThemeProvider Created");
            return ThemeProvider(
              getIt<LocalStorageService>(),
            );
          },
        ),

        /// Splash
        ChangeNotifierProvider(
          create: (_) {
            print("✅ SplashViewModel Created");

            final service = getIt<SplashService>();

            print("✅ SplashService Resolved");

            return SplashViewModel(service);
          },
        ),

        /// Intro
        ChangeNotifierProvider(
          create: (_) => IntroViewModel(
            getIt<IntroService>(),
            getIt<LocalStorageService>(),
          ),
        ),

        /// Network
        ChangeNotifierProvider(
          create: (_) {
            print("✅ NetworkProvider Created");

            return NetworkProvider(
              getIt<NetworkService>(),
            );
          },
        ),

        /// Authentication
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(getIt<AuthRepository>()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      navigatorKey: NavigationService.navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Y2Worry Join',

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,

      initialRoute: AppRoutes.splash,
      routes: AppPages.routes,

      builder: (context, child) {
        return AppWrapper(child: child!);
      },
    );
  }
}
