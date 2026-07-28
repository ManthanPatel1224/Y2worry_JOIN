import 'package:flutter/material.dart';

import '../../../core/utils/app_size.dart';

class AppointmentEmptyState extends StatelessWidget {

  const AppointmentEmptyState({super.key});

  @override
  Widget build(BuildContext context) {

    AppSize.init(context);

    return Padding(

      padding: EdgeInsets.only(
        top: AppSize.h(80),
      ),

      child: Column(

        children: [

          Icon(
            Icons.event_busy_outlined,
            size: 90,
            color: Colors.grey.shade400,
          ),

          SizedBox(
            height: AppSize.h(20),
          ),

          Text(
            "No Appointments Found",

            style: TextStyle(

              fontSize: AppSize.sp(18),

              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(
            height: AppSize.h(8),
          ),

          Text(

            "Your appointments will appear here.",

            textAlign: TextAlign.center,

            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}