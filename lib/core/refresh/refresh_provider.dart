import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'refresh_service.dart';

/// Global RefreshService.
///
/// This service is responsible for refreshing
/// the currently active screen when needed.
final refreshServiceProvider = Provider<RefreshService>((ref) {
  return RefreshService();
});
