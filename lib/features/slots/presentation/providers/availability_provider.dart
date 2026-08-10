import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../data/models/create_availability_request.dart';
import '../../data/repositories/availability_repository.dart';
import '../state/availability_state.dart';

final availabilityRepositoryProvider =
Provider<AvailabilityRepository>((ref) {
  return getIt<AvailabilityRepository>();
});

final availabilityProvider =
AsyncNotifierProvider<AvailabilityNotifier, AvailabilityState>(
  AvailabilityNotifier.new,
);

class AvailabilityNotifier
    extends AsyncNotifier<AvailabilityState> {
  AvailabilityRepository get _repository =>
      ref.read(availabilityRepositoryProvider);

  // ==================================================
  // Build
  // ==================================================

  @override
  Future<AvailabilityState> build() async {
    return _fetchAvailabilities();
  }

  // ==================================================
  // Fetch Availabilities
  // ==================================================

  Future<AvailabilityState> _fetchAvailabilities() async {
    final availabilities =
    await _repository.getAvailabilities();

    return AvailabilityState.fromApi(
      availabilities,
    );
  }

  // ==================================================
  // Refresh
  // ==================================================

  Future<void> refresh() async {
    state = const AsyncLoading();

    try {
      final data = await _fetchAvailabilities();

      state = AsyncData(data);
    } catch (e, stack) {
      debugPrint(
        'GET AVAILABILITIES ERROR => $e',
      );
      debugPrint(
        stack.toString(),
      );

      state = AsyncError(e, stack);
    }
  }

  // ==================================================
  // Create Availability
  // ==================================================

  Future<void> createAvailability({
    required CreateAvailabilityRequest request,
  }) async {
    state = const AsyncLoading();

    try {
      // 1. Create availability
      await _repository.createAvailability(
        request: request,
      );

      // 2. Fetch latest data
      final data = await _fetchAvailabilities();

      // 3. Update Manage Slots UI
      state = AsyncData(data);
    } catch (e, stack) {
      debugPrint(
        'CREATE AVAILABILITY ERROR => $e',
      );
      debugPrint(
        stack.toString(),
      );

      state = AsyncError(e, stack);

      rethrow;
    }
  }

  // ==================================================
  // Reset
  // ==================================================

  void reset() {
    state = const AsyncData(
      AvailabilityState.empty(),
    );
  }
}