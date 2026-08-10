import '../datasource/appointment_remote_datasource.dart';
import '../models/appointment_page_model.dart';
import 'appointment_repository.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  AppointmentRepositoryImpl(this._remoteDataSource);

  final AppointmentRemoteDataSource _remoteDataSource;

  @override
  Future<AppointmentPageModel> getAppointments() async {
    return _remoteDataSource.getAppointments();
  }

  @override
  Future<void> confirmAppointment({required int appointmentId}) {
    return _remoteDataSource.confirmAppointment(appointmentId: appointmentId);
  }

  @override
  Future<void> rejectAppointment({required int appointmentId}) {
    return _remoteDataSource.rejectAppointment(appointmentId: appointmentId);
  }

  @override
  Future<void> startAppointment({required int appointmentId}) {
    return _remoteDataSource.startAppointment(appointmentId: appointmentId);
  }

  @override
  Future<void> completeAppointment({
    required int appointmentId,
  }) {
    return _remoteDataSource.completeAppointment(
      appointmentId: appointmentId,
    );
  }
}
