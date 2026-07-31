import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'connectivity_service.dart';

/// Provides the ConnectivityService instance.
///
/// This is a simple dependency provider.
/// Other Riverpod providers can read this service.
final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

/// Provides the current network connectivity status.
///
/// Emits:
/// - true  -> Internet Available
/// - false -> No Internet
///
/// Automatically updates whenever connectivity changes.
final connectivityProvider = StreamProvider<bool>((ref) {
  final service = ref.watch(connectivityServiceProvider);

  return service.onConnectivityChanged;
});

/// Returns the current connectivity state once.
///
/// Useful when:
/// - Splash Screen
/// - App Initialization
/// - Retry Button
///
/// Unlike [connectivityProvider], this does not keep listening.
final connectivityStatusProvider = FutureProvider<bool>((ref) async {
  final service = ref.watch(connectivityServiceProvider);

  return service.isConnected();
});
