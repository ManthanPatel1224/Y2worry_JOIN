import 'package:flutter/material.dart';
import '../network/connectivity/connectivity_listener.dart';
import 'app_lifecycle.dart';

class AppWrapper extends StatelessWidget {
  final Widget child;

  const AppWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ConnectivityListener(
      child: AppLifecycle(
        child: child,
      ),
    );
  }
}