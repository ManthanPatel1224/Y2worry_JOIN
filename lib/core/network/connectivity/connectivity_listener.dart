import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'connectivity_provider.dart';

class ConnectivityListener extends ConsumerStatefulWidget {
  const ConnectivityListener({
    super.key,
    required this.child,
    this.onReconnect,
  });

  final Widget child;

  /// Called once whenever the device reconnects.
  final Future<void> Function()? onReconnect;

  @override
  ConsumerState<ConnectivityListener> createState() =>
      _ConnectivityListenerState();
}

class _ConnectivityListenerState extends ConsumerState<ConnectivityListener> {
  ProviderSubscription<AsyncValue<bool>>? _subscription;

  bool? _previousConnectionState;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _subscription = ref.listenManual<AsyncValue<bool>>(connectivityProvider, (
        previous,
        next,
      ) {
        next.whenData((isConnected) async {
          // Ignore the very first value.
          if (_previousConnectionState == null) {
            _previousConnectionState = isConnected;
            return;
          }

          // Offline -> Online
          if (_previousConnectionState == false && isConnected) {
            await widget.onReconnect?.call();
          }

          _previousConnectionState = isConnected;
        });
      });
    });
  }

  @override
  void dispose() {
    _subscription?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
