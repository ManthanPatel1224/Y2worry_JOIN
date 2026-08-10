import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../data/models/appointment_status.dart';

class AppointmentStatusChip extends StatelessWidget {
  const AppointmentStatusChip({super.key, required this.status});

  final AppointmentStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        status.displayName,
        style: TextStyle(
          color: _textColor,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Color get _backgroundColor {
    switch (status) {
      case AppointmentStatus.pending:
        return const Color(0xFFFFF3E0);

      case AppointmentStatus.confirmed:
        return const Color(0xFFE8F5E9);

      case AppointmentStatus.inProgress:
        return const Color(0xFFE3F2FD);

      case AppointmentStatus.completed:
        return const Color(0xFFF3F4F6);

      case AppointmentStatus.cancelled:
        return const Color(0xFFFFEBEE);

      case AppointmentStatus.noShow:
        return const Color(0xFFFFF8E1);

      case AppointmentStatus.unknown:
        return Colors.grey.shade200;
    }
  }

  Color get _textColor {
    switch (status) {
      case AppointmentStatus.pending:
        return Colors.orange.shade800;

      case AppointmentStatus.confirmed:
        return Colors.green.shade700;

      case AppointmentStatus.inProgress:
        return AppColors.primary;

      case AppointmentStatus.completed:
        return Colors.grey.shade700;

      case AppointmentStatus.cancelled:
        return Colors.red.shade700;

      case AppointmentStatus.noShow:
        return Colors.amber.shade800;

      case AppointmentStatus.unknown:
        return Colors.grey;
    }
  }
}
