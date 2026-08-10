import '../models/availability_model.dart';
import '../models/create_availability_request.dart';

abstract class AvailabilityRepository {
  /// Fetches all availability configurations
  Future<List<AvailabilityModel>> getAvailabilities();

  /// Creates a new availability/slot configuration.
  Future<void> createAvailability({
    required CreateAvailabilityRequest request,
  });
}