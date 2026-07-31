import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../state/offline_state.dart';
import 'connectivity_provider.dart';

class NetworkGuard extends ConsumerWidget {
  const NetworkGuard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectivity = ref.watch(connectivityProvider);

    return connectivity.when(
      // Show the current screen while checking connectivity
      // to avoid flickering during app startup.
      loading: () => child,

      // If the connectivity stream throws an error,
      // don't block the application.
      error: (_, __) => child,

      data: (isConnected) {
        if (isConnected) {
          return child;
        }

        return OfflineState(
          onRetry: () async {
            final isConnected = await ref.refresh(
              connectivityStatusProvider.future,
            );

            if (isConnected) {
              // The connectivity stream will emit true automatically,
              // and ConnectivityListener will trigger onReconnect().
            }
          },
        );
      },
    );
  }
}
