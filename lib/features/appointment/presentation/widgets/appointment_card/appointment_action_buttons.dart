import 'package:flutter/material.dart';

import '../../../../../core/utils/app_size.dart';
import '../../../data/models/appointment_action.dart';
import '../../../data/models/appointment_action_type.dart';

class AppointmentActionButtons extends StatelessWidget {
  const AppointmentActionButtons({
    super.key,
    required this.actions,
    required this.onAction,
  });

  final List<AppointmentAction> actions;
  final ValueChanged<AppointmentActionType> onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(actions.length, (index) {
        final action = actions[index];

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : 4,
              right: index == actions.length - 1 ? 0 : 4,
            ),
            child: SizedBox(
              height: 44,
              child: OutlinedButton.icon(
                onPressed: () {
                  debugPrint("Button Pressed : ${action.label}");
                  onAction(action.type);
                },
                icon: Icon(action.icon, size: 18),
                label: Text(
                  action.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: action.color,
                  backgroundColor: action.color.withOpacity(.06),
                  side: BorderSide(
                    color: action.color.withOpacity(.18),
                    width: 1.2,
                  ),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  textStyle: TextStyle(
                    fontSize: AppSize.sp(12),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
