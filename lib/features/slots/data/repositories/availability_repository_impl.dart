import '../datasource/availability_remote_datasource.dart';
import '../models/availability_model.dart';
import '../models/create_availability_request.dart';
import 'availability_repository.dart';

class AvailabilityRepositoryImpl implements AvailabilityRepository {
  AvailabilityRepositoryImpl(this._remoteDataSource);

  final AvailabilityRemoteDataSource _remoteDataSource;

  @override
  Future<List<AvailabilityModel>> getAvailabilities() {
    return _remoteDataSource.getAvailabilities();
  }

  @override
  Future<void> createAvailability({
    required CreateAvailabilityRequest request,
  }) {
    return _remoteDataSource.createAvailability(
      request: request,
    );
  }
}