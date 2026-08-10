import '../../data/models/appointment_action_type.dart';
import '../../data/models/appointment_status.dart';

class AppointmentCardData {
  const AppointmentCardData({
    required this.id,
    required this.patientName,
    required this.initials,
    required this.date,
    required this.time,
    required this.bookingType,
    required this.amount,
    required this.status,
    required this.actions,
  });

  final int id;

  final String patientName;

  final String initials;

  final String date;

  final String time;

  final String bookingType;

  final String amount;

  final AppointmentStatus status;

  final List<AppointmentActionType> actions;
}