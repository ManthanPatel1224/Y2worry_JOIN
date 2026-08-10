import 'package:flutter/material.dart';

import '../../../../../core/utils/app_size.dart';
import '../../../data/models/appointment_action_type.dart';
import '../../../data/models/appointment_model.dart';
import '../../../domain/services/appointment_action_service.dart';
import 'appointment_action_buttons.dart';
import 'appointment_card_body.dart';
import 'appointment_card_header.dart';

class AppointmentCard extends StatelessWidget {
  const AppointmentCard({
    super.key,
    required this.appointment,
    required this.onAction,
    required this.onTap,
  });

  final AppointmentModel appointment;

  final ValueChanged<AppointmentActionType> onAction;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final actions = AppointmentActionService.actions(appointment: appointment);

    return Container(
      margin: EdgeInsets.only(bottom: AppSize.h(16)),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          splashFactory: InkRipple.splashFactory,
          child: Padding(
            padding: EdgeInsets.all(AppSize.w(18)),
            child: Column(
              children: [
                /// Header
                AppointmentCardHeader(appointment: appointment),

                SizedBox(height: AppSize.h(18)),

                /// Body
                AppointmentCardBody(appointment: appointment),

                SizedBox(height: AppSize.h(18)),

                Divider(color: Colors.grey.shade200, thickness: 1, height: 1),

                SizedBox(height: AppSize.h(18)),

                /// Buttons
                AppointmentActionButtons(actions: actions, onAction: onAction),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
