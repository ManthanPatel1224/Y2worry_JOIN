import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_size.dart';
import '../viewmodels/splash_viewModel.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _fadeAnimation;

  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _scaleAnimation = Tween<double>(
      begin: .8,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
  }

  Future<void> _initialize() async {
    final provider =
    context.read<SplashViewModel>();

    final route =
    await provider.initializeApp();

    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      route,
    );
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xff2572BC),
        statusBarIconBrightness:
        Brightness.light,
        statusBarBrightness:
        Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor:
        const Color(0xff2572BC),

        body: SafeArea(
          child: Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [

                    /// Logo

                    Container(
                      height: AppSize.w(120),
                      width: AppSize.w(120),
                      padding: EdgeInsets.all(
                        AppSize.w(18),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black
                                .withOpacity(.15),
                            blurRadius: 25,
                            offset:
                            const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Image.asset(
                          "assets/logo/an_logo.png",
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    SizedBox(
                      height: AppSize.h(30),
                    ),

                    Text(
                      "Y2Worry Join",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: AppSize.sp(28),
                        fontWeight: FontWeight.w700,
                        letterSpacing: .5,
                      ),
                    ),

                    SizedBox(
                      height: AppSize.h(10),
                    ),

                    Text(
                      "Professional Dashboard",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: AppSize.sp(14),
                        letterSpacing: .8,
                      ),
                    ),

                    SizedBox(
                      height: AppSize.h(40),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Version 1.0.0",
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                      ),
                    ),

                    SizedBox(
                      height: AppSize.h(8),
                    ),

                    SizedBox(
                      height: 30,
                      width: 30,
                      child:
                      const CircularProgressIndicator(
                        strokeWidth: 2.8,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}