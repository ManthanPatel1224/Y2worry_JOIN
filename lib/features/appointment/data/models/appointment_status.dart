enum AppointmentStatus {
  pending,
  confirmed,
  inProgress,
  completed,
  cancelled,
  noShow,
  unknown,
}

extension AppointmentStatusExtension on AppointmentStatus {
  static AppointmentStatus fromApi(String? value) {
    switch (value) {
      case 'pending':
        return AppointmentStatus.pending;

      case 'confirmed':
        return AppointmentStatus.confirmed;

      case 'in_progress':
        return AppointmentStatus.inProgress;

      case 'completed':
        return AppointmentStatus.completed;

      case 'cancelled':
        return AppointmentStatus.cancelled;

      case 'no_show':
        return AppointmentStatus.noShow;

      default:
        return AppointmentStatus.unknown;
    }
  }

  String get apiValue {
    switch (this) {
      case AppointmentStatus.pending:
        return 'pending';

      case AppointmentStatus.confirmed:
        return 'confirmed';

      case AppointmentStatus.inProgress:
        return 'in_progress';

      case AppointmentStatus.completed:
        return 'completed';

      case AppointmentStatus.cancelled:
        return 'cancelled';

      case AppointmentStatus.noShow:
        return 'no_show';

      case AppointmentStatus.unknown:
        return '';
    }
  }

  String get displayName {
    switch (this) {
      case AppointmentStatus.pending:
        return 'Pending';

      case AppointmentStatus.confirmed:
        return 'Confirmed';

      case AppointmentStatus.inProgress:
        return 'In Progress';

      case AppointmentStatus.completed:
        return 'Completed';

      case AppointmentStatus.cancelled:
        return 'Cancelled';

      case AppointmentStatus.noShow:
        return 'No Show';

      case AppointmentStatus.unknown:
        return 'Unknown';
    }
  }

  bool get isPending => this == AppointmentStatus.pending;

  bool get isConfirmed => this == AppointmentStatus.confirmed;

  bool get isInProgress => this == AppointmentStatus.inProgress;

  bool get isCompleted => this == AppointmentStatus.completed;

  bool get isCancelled => this == AppointmentStatus.cancelled;

  bool get isNoShow => this == AppointmentStatus.noShow;

  bool get isUnknown => this == AppointmentStatus.unknown;
}
