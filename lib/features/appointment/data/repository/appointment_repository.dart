import '../models/appointment_page_model.dart';

abstract class AppointmentRepository {
  /// Fetch all appointments.
  Future<AppointmentPageModel> getAppointments();

  Future<void> confirmAppointment({required int appointmentId});

  Future<void> rejectAppointment({required int appointmentId});

  Future<void> startAppointment({required int appointmentId});

  Future<void> completeAppointment({
    required int appointmentId,
  });
}
