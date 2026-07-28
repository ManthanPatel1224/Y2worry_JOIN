import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class AppointmentCard extends StatelessWidget {
  final String patientName;
  final String dateTime;
  final String amount;
  final String status;
  final bool isEmergency;

  const AppointmentCard({
    super.key,
    required this.patientName,
    required this.dateTime,
    required this.amount,
    required this.status,
    this.isEmergency = false,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Container(
      margin: EdgeInsets.only(bottom: AppSize.h(12)),

      padding: EdgeInsets.all(AppSize.w(14)),

      decoration: BoxDecoration(
        color: context.cardBg,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: context.borderColor),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Theme.of(
              context,
            ).colorScheme.primary.withOpacity(.1),

            child: Text(
              patientName[0],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),

          SizedBox(width: AppSize.w(12)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  patientName,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: AppSize.sp(13),
                    color: context.primaryText,
                  ),
                ),

                SizedBox(height: AppSize.h(3)),

                Text(
                  dateTime,
                  style: TextStyle(
                    color: context.secondaryText,
                    fontSize: AppSize.sp(11),
                  ),
                ),

                if (isEmergency)
                  Padding(
                    padding: EdgeInsets.only(top: AppSize.h(6)),

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(.1),
                        borderRadius: BorderRadius.circular(50),
                      ),

                      child: const Text(
                        "Emergency",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,

            children: [
              Text(
                amount,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: AppSize.sp(14),
                  color: context.primaryText,
                ),
              ),

              SizedBox(height: AppSize.h(6)),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),

                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(.1),
                  borderRadius: BorderRadius.circular(50),
                ),

                child: Text(
                  status,
                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
