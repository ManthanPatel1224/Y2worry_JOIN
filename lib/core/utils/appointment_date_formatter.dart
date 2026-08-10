import '../../features/appointment/data/models/appointment_model.dart';
import 'package:intl/intl.dart';

class AppointmentDateFormatter {
  AppointmentDateFormatter._();

  static final DateFormat _dateFormat = DateFormat('dd MMM yyyy');
  static final DateFormat _dayFormat = DateFormat('EEEE');
  static final DateFormat _dateTimeFormat = DateFormat('dd MMM yyyy • hh:mm a');

  static String date(DateTime? value) {
    if (value == null) return '-';

    return _dateFormat.format(value);
  }

  static String day(DateTime? value) {
    if (value == null) return '-';

    return _dayFormat.format(value);
  }

  static String dateTime(DateTime? value) {
    if (value == null) return '-';

    return _dateTimeFormat.format(value);
  }

  static String appointmentTime(AppointmentModel appointment) {
    if (appointment.startTime.isEmpty && appointment.endTime.isEmpty) {
      return '-';
    }

    return '${appointment.startTime} - ${appointment.endTime}';
  }

  static String appointmentDate(AppointmentModel appointment) {
    return date(appointment.appointmentDate);
  }

  static String appointmentDay(AppointmentModel appointment) {
    return day(appointment.appointmentDate);
  }
}
