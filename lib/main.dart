import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app/app_wrapper.dart';
import 'core/network/services/network_provider.dart';
import 'core/storage/local_storage.dart';
import 'core/services/navigation_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'features/auth/presentation/controller/auth_controller.dart';
import 'features/intro/controller/intro_controller.dart';
import 'features/splash/controller/splash_provider.dart';
import 'routes/app_pages.dart';
import 'routes/app_route.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await LocalStorageService.instance.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),

        ChangeNotifierProvider(create: (_) => SplashProvider()),

        ChangeNotifierProvider(create: (_) => IntroController()),

        ChangeNotifierProvider(create: (_) => NetworkProvider()),

        ChangeNotifierProvider(create: (_) => AuthController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      navigatorKey: NavigationService.navigatorKey,
      debugShowCheckedModeBanner: false,

      title: "Y2Worry Join",

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,

      initialRoute: AppRoutes.splash,

      routes: AppPages.routes,

        builder: (context, child) {
          return AppWrapper(
            child: child!,
          );
      },
    );
  }
}
