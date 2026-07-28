import 'package:flutter/material.dart';

import '../network/services/network_listener.dart';
import 'app_lifecycle.dart';

class AppWrapper extends StatelessWidget {
  final Widget child;

  const AppWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return NetworkListener(
      child: AppLifecycle(
        child: child,
      ),
    );
  }
}