import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart' as provider;

import 'core/app/app_wrapper.dart';
import 'core/di/injection.dart';
import 'core/services/local_storage_service.dart';
import 'core/services/navigation_service.dart';
import 'core/state/app_provider_container.dart';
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
    UncontrolledProviderScope(
      container: appProviderContainer,
      child: provider.MultiProvider(
        providers: [
          /// Theme
          provider.ChangeNotifierProvider(
            create: (_) => ThemeProvider(getIt<LocalStorageService>()),
          ),

          /// Splash
          provider.ChangeNotifierProvider(
            create: (_) => SplashViewModel(getIt<SplashService>()),
          ),

          /// Intro
          provider.ChangeNotifierProvider(
            create: (_) => IntroViewModel(
              getIt<IntroService>(),
              getIt<LocalStorageService>(),
            ),
          ),

          /// Authentication
          provider.ChangeNotifierProvider(
            create: (_) => AuthViewModel(getIt<AuthRepository>()),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = provider.Provider.of<ThemeProvider>(context);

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
