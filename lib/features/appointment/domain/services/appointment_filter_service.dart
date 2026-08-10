import '../../data/models/appointment_filter.dart';
import '../../data/models/appointment_model.dart';
import '../../data/models/appointment_status.dart';

class AppointmentFilterService {
  const AppointmentFilterService._();

  static List<AppointmentModel> apply({
    required List<AppointmentModel> appointments,
    required AppointmentFilter filter,
    required String searchQuery,
  }) {
    Iterable<AppointmentModel> items = appointments;

    // Search
    if (searchQuery.trim().isNotEmpty) {
      final query = searchQuery.toLowerCase();

      items = items.where((appointment) {
        return appointment.bookingName.toLowerCase().contains(query) ||
            appointment.bookingPhone.toLowerCase().contains(query) ||
            appointment.professional.user.name.toLowerCase().contains(query);
      });
    }

    // Filter
    switch (filter) {
      case AppointmentFilter.all:
        break;

      case AppointmentFilter.upcoming:
        items = items.where((appointment) => appointment.status.isConfirmed);
        break;

      case AppointmentFilter.ongoing:
        items = items.where((appointment) => appointment.status.isInProgress);
        break;

      case AppointmentFilter.completed:
        items = items.where((appointment) => appointment.status.isCompleted);
        break;

      case AppointmentFilter.cancelled:
        items = items.where(
          (appointment) =>
              appointment.status.isCancelled || appointment.status.isNoShow,
        );
        break;
    }

    return items.toList();
  }
}
