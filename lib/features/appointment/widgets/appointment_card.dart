import 'package:flutter/material.dart';
import 'package:y_to_worry_join/core/theme/app_colors.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';
import '../data/models/appointment_model.dart';

class AppointmentCard extends StatefulWidget {
  final AppointmentModel appointment;

  final VoidCallback? onAccept;
  final VoidCallback? onReject;
  final VoidCallback? onView;

  const AppointmentCard({
    super.key,
    required this.appointment,
    this.onAccept,
    this.onReject,
    this.onView,
  });

  @override
  State<AppointmentCard> createState() =>
      _AppointmentCardState();
}

class _AppointmentCardState
    extends State<AppointmentCard>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  late Animation<double> fade;

  late Animation<Offset> slide;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );

    fade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(controller);

    slide = Tween<Offset>(
      begin: const Offset(0, .15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeOut,
      ),
    );

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Color statusColor() {
    switch (widget.appointment.status) {

      case "Completed":
        return Colors.green;

      case "Pending":
        return Colors.orange;

      case "Cancelled":
        return Colors.red;

      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {

    AppSize.init(context);

    return FadeTransition(

      opacity: fade,

      child: SlideTransition(

        position: slide,

        child: Container(

          margin: EdgeInsets.only(
            bottom: AppSize.h(16),
          ),

          padding: EdgeInsets.all(
            AppSize.w(16),
          ),

          decoration: BoxDecoration(

            color: context.cardBg,

            borderRadius:
            BorderRadius.circular(24),

            border: Border.all(
              color: context.borderColor,
            ),

            boxShadow: [

              BoxShadow(
                color: Colors.black.withOpacity(.04),
                blurRadius: 16,
                offset: const Offset(0,8),
              )
            ],
          ),

          child: Column(

            children: [

              //----------------------------------
              // TOP
              //----------------------------------

              Row(

                children: [

                  CircleAvatar(

                    radius: 28,

                    backgroundColor:
                    AppColors.primary.withOpacity(.12),

                    child: Text(

                      widget.appointment.patientName[0],

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  SizedBox(
                    width: AppSize.w(14),
                  ),

                  Expanded(

                    child: Column(

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(

                          widget.appointment.patientName,

                          style: TextStyle(

                            fontWeight:
                            FontWeight.bold,

                            fontSize:
                            AppSize.sp(16),

                            color:
                            context.primaryText,
                          ),
                        ),

                        SizedBox(
                          height: AppSize.h(4),
                        ),

                        Text(

                          "${widget.appointment.date} • ${widget.appointment.time}",

                          style: TextStyle(

                            color:
                            context.secondaryText,

                            fontSize:
                            AppSize.sp(12),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(

                    padding: EdgeInsets.symmetric(
                      horizontal: AppSize.w(10),
                      vertical: AppSize.h(6),
                    ),

                    decoration: BoxDecoration(

                      color:
                      statusColor().withOpacity(.12),

                      borderRadius:
                      BorderRadius.circular(30),
                    ),

                    child: Text(

                      widget.appointment.status,

                      style: TextStyle(

                        color: statusColor(),

                        fontWeight: FontWeight.w700,

                        fontSize: AppSize.sp(11),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: AppSize.h(18),
              ),

              //----------------------------------
              // DETAILS
              //----------------------------------

              Row(

                children: [

                  _info(
                    Icons.medical_services_outlined,
                    widget.appointment.type,
                  ),

                  SizedBox(
                    width: AppSize.w(20),
                  ),

                  _info(
                    Icons.currency_rupee,
                    widget.appointment.amount,
                  ),
                ],
              ),

              SizedBox(
                height: AppSize.h(20),
              ),

              //----------------------------------
              // BUTTONS
              //----------------------------------

              Row(

                children: [

                  Expanded(

                    child: OutlinedButton(

                      onPressed:
                      widget.onReject,

                      style:
                      OutlinedButton.styleFrom(

                        foregroundColor:
                        Colors.red,

                        side:
                        const BorderSide(
                          color: Colors.red,
                        ),

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(14),
                        ),
                      ),

                      child: const Text(
                        "Reject",
                      ),
                    ),
                  ),

                  SizedBox(
                    width: AppSize.w(10),
                  ),

                  Expanded(

                    child: ElevatedButton(

                      onPressed:
                      widget.onAccept,

                      style:
                      ElevatedButton.styleFrom(

                        backgroundColor:
                        Colors.green,

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(14),
                        ),
                      ),

                      child: const Text(
                        "Accept",
                      ),
                    ),
                  ),

                  SizedBox(
                    width: AppSize.w(10),
                  ),

                  Expanded(

                    child: ElevatedButton(

                      onPressed:
                      widget.onView,

                      child: const Text(
                        "View",
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _info(
      IconData icon,
      String value,
      ){

    return Row(

      children: [

        Icon(
          icon,
          size: 18,
          color: AppColors.primary,
        ),

        SizedBox(
          width: AppSize.w(5),
        ),

        Text(
          value,
          style: TextStyle(
            fontSize: AppSize.sp(13),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}