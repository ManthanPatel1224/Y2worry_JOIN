import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/utils/app_size.dart';
import '../controller/appointment_controller.dart';
import '../widgets/appointment_card.dart';
import '../widgets/appointment_card_shimer.dart';
import '../widgets/appointment_empty_state.dart';
import '../widgets/appointment_filter.dart';
import '../widgets/appointment_header.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return ChangeNotifierProvider(
      create: (_) => AppointmentController(),

      child: Consumer<AppointmentController>(
        builder: (context, controller, _) {

          return Scaffold(

            appBar: AppBar(

              elevation: 0,

              title: const Text(
                "Appointments",
              ),

              actions: [

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.search_rounded,
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.filter_alt_outlined,
                  ),
                ),
              ],
            ),

            body: SafeArea(

              child: Column(

                children: [

                  Expanded(

                    child: RefreshIndicator(

                      onRefresh: () async {

                        await Future.delayed(
                          const Duration(seconds: 1),
                        );
                      },

                      child: SingleChildScrollView(

                        physics:
                        const AlwaysScrollableScrollPhysics(),

                        padding: EdgeInsets.all(
                          AppSpacing.screenPadding,
                        ),

                        child: Column(

                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            AppointmentHeaderCard(

                              availableSlots: 12,

                              todayAppointments: 5,

                              onCreateSlot: () {

                                print("Create Slot");
                              },

                              onManageSlots: () {

                                print("Manage Slot");
                              },
                            ),

                            SizedBox(
                              height: AppSize.h(22),
                            ),

                            const AppointmentFilterTabs(),

                            SizedBox(
                              height: AppSize.h(20),
                            ),

                            if(controller.isLoading)

                              ...List.generate(

                                5,

                                    (_) => const AppointmentCardShimmer(),
                              )

                            else if(controller.filteredAppointments.isEmpty)

                              const AppointmentEmptyState()

                            else

                              ListView.builder(

                                shrinkWrap: true,

                                physics:
                                const NeverScrollableScrollPhysics(),

                                itemCount:
                                controller.filteredAppointments.length,

                                itemBuilder: (_, index){

                                  final appointment =
                                  controller.filteredAppointments[index];

                                  return AppointmentCard(

                                    appointment: appointment,

                                    onAccept: (){

                                      print("Accept");
                                    },

                                    onReject: (){

                                      print("Reject");
                                    },

                                    onView: (){

                                      print("View Details");
                                    },
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            floatingActionButton: FloatingActionButton.extended(

              onPressed: (){

                print("Create Appointment Slot");
              },

              icon: const Icon(Icons.add),

              label: const Text(
                "Create Slot",
              ),
            ),
          );
        },
      ),
    );
  }
}