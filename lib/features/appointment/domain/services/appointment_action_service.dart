import 'package:flutter/material.dart';

import '../../data/models/appointment_action.dart';
import '../../data/models/appointment_action_type.dart';
import '../../data/models/appointment_model.dart';
import '../../data/models/appointment_status.dart';

class AppointmentActionService {
  const AppointmentActionService._();

  static List<AppointmentAction> actions({
    required AppointmentModel appointment,
  }) {
    switch (appointment.status) {
      case AppointmentStatus.pending:
        return const [
          AppointmentAction(
            type: AppointmentActionType.reject,
            label: 'Reject',
            icon: Icons.close_rounded,
            color: Colors.red,
          ),
          AppointmentAction(
            type: AppointmentActionType.confirm,
            label: 'Confirm',
            icon: Icons.check_rounded,
            color: Colors.green,
          ),
          AppointmentAction(
            type: AppointmentActionType.view,
            label: 'View',
            icon: Icons.visibility_outlined,
            color: Colors.blue,
          ),
        ];

      case AppointmentStatus.confirmed:
        return const [
          AppointmentAction(
            type: AppointmentActionType.start,
            label: 'Start',
            icon: Icons.play_arrow_rounded,
            color: Colors.green,
          ),
          AppointmentAction(
            type: AppointmentActionType.view,
            label: 'View',
            icon: Icons.visibility_outlined,
            color: Colors.blue,
          ),
        ];

      case AppointmentStatus.inProgress:
        return const [
          AppointmentAction(
            type: AppointmentActionType.complete,
            label: 'Complete',
            icon: Icons.check_circle_outline,
            color: Colors.green,
          ),
          AppointmentAction(
            type: AppointmentActionType.view,
            label: 'View',
            icon: Icons.visibility_outlined,
            color: Colors.blue,
          ),
        ];

      case AppointmentStatus.completed:
      case AppointmentStatus.cancelled:
      case AppointmentStatus.noShow:
      case AppointmentStatus.unknown:
        return const [
          AppointmentAction(
            type: AppointmentActionType.view,
            label: 'View',
            icon: Icons.visibility_outlined,
            color: Colors.blue,
          ),
        ];
    }
  }
}