import 'package:flutter/material.dart';

import 'connectivity_banner.dart';

class NetworkListener extends StatelessWidget {
  final Widget child;

  const NetworkListener({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        const ConnectivityBanner(),
      ],
    );
  }
}