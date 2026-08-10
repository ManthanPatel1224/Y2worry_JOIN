import 'package:flutter/material.dart';

import '../../data/models/appointment_action_type.dart';

class AppointmentAction {
  const AppointmentAction({
    required this.type,
    required this.label,
    required this.icon,
    required this.color,
  });

  final AppointmentActionType type;

  final String label;

  final IconData icon;

  final Color color;
}
