import 'package:flutter/material.dart';

import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/app_size.dart';
import '../../../../widgets/app_card.dart';

class AppointmentCard extends StatelessWidget {
  final String patientName;
  final String dateTime;
  final String amount;
  final String status;
  final bool isEmergency;
  final VoidCallback? onTap;

  const AppointmentCard({
    super.key,
    required this.patientName,
    required this.dateTime,
    required this.amount,
    required this.status,
    this.isEmergency = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppCard(
      margin: EdgeInsets.only(bottom: AppSize.h(12)),
      padding: EdgeInsets.all(AppSize.w(14)),
      onTap: onTap,
      child: Row(
        children: [
          /// Avatar
          CircleAvatar(
            radius: 22,
            backgroundColor: colorScheme.primary.withOpacity(.10),
            child: Text(
              patientName.isNotEmpty ? patientName[0].toUpperCase() : "?",
              style: theme.textTheme.titleMedium?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(width: AppSize.w(12)),

          /// Patient Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  patientName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: context.primaryText,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: AppSize.h(4)),

                Text(
                  dateTime,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: context.secondaryText,
                  ),
                ),

                if (isEmergency) ...[
                  SizedBox(height: AppSize.h(8)),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.error.withOpacity(.10),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      "Emergency",
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          SizedBox(width: AppSize.w(12)),

          /// Amount & Status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: context.primaryText,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: AppSize.h(8)),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(.10),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  status,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: Colors.green,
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
