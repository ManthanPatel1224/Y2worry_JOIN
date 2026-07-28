import 'package:flutter/material.dart';

class AppLifecycle extends StatefulWidget {
  final Widget child;

  const AppLifecycle({
    super.key,
    required this.child,
  });

  @override
  State<AppLifecycle> createState() =>
      _AppLifecycleState();
}

class _AppLifecycleState
    extends State<AppLifecycle>
    with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();

    print("🔥 AppLifecycle Initialized");

    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    print("🔥 AppLifecycle Disposed");

    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(
      AppLifecycleState state,
      ) {

    switch (state) {
      case AppLifecycleState.resumed:
        print("🟢 APP RESUMED");
        break;

      case AppLifecycleState.inactive:
        print("🟡 APP INACTIVE");
        break;

      case AppLifecycleState.paused:
        print("🟠 APP PAUSED");
        break;

      case AppLifecycleState.hidden:
        print("🔵 APP HIDDEN");
        break;

      case AppLifecycleState.detached:
        print("🔴 APP DETACHED");
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}