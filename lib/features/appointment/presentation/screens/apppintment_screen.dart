import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/network/connectivity/network_guard.dart';
import '../../../../core/state/error_state.dart';
import '../../../../core/utils/app_size.dart';
import '../../../../widgets/app_message.dart';
import '../../../slots/presentation/screens/slots_screen.dart';
import '../../data/models/appointment_action_type.dart';
import '../../data/models/appointment_model.dart';
import '../../domain/services/appointment_action_service.dart';
import '../providers/appointment_provider.dart';
import '../widgets/appointment_card/appointment_card.dart';
import '../widgets/appointment_empty_state.dart';
import '../widgets/appointment_filter_tabs.dart';
import '../widgets/appointment_header.dart';
import '../widgets/appointment_loading.dart';
import '../widgets/appointment_search_bar.dart';
import '../widgets/details/appointment_details_bottom_sheet.dart';

class AppointmentScreen extends ConsumerStatefulWidget {
  const AppointmentScreen({super.key});

  @override
  ConsumerState<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends ConsumerState<AppointmentScreen> {
  Future<void> _handleAppointmentAction(
    AppointmentActionType action,
    AppointmentModel appointment,
  ) async {
    switch (action) {
      case AppointmentActionType.view:
        _openAppointmentDetails(appointment);
        return;

      case AppointmentActionType.confirm:
        try {
          await ref
              .read(appointmentProvider.notifier)
              .confirmAppointment(appointmentId: appointment.id);

          if (!mounted) return;

          AppMessage.success(context, "Appointment confirmed successfully.");
        } catch (e) {
          if (!mounted) return;

          AppMessage.error(
            context,
            e.toString().replaceFirst("Exception: ", ""),
          );
        }
        break;

      case AppointmentActionType.reject:
        try {
          await ref
              .read(appointmentProvider.notifier)
              .rejectAppointment(appointmentId: appointment.id);

          if (!mounted) return;

          AppMessage.success(context, "Appointment rejected successfully.");
        } catch (e) {
          if (!mounted) return;

          AppMessage.error(
            context,
            e.toString().replaceFirst("Exception: ", ""),
          );
        }
        break;

      case AppointmentActionType.start:
        try {
          await ref
              .read(appointmentProvider.notifier)
              .startAppointment(appointmentId: appointment.id);

          if (!mounted) return;

          AppMessage.success(context, "Appointment started successfully.");
        } catch (e) {
          if (!mounted) return;

          AppMessage.error(
            context,
            e.toString().replaceFirst("Exception: ", ""),
          );
        }
        break;

      case AppointmentActionType.complete:
        try {
          await ref
              .read(appointmentProvider.notifier)
              .completeAppointment(appointmentId: appointment.id);

          if (!mounted) return;

          AppMessage.success(context, "Appointment completed successfully.");
        } catch (e) {
          if (!mounted) return;

          AppMessage.error(
            context,
            e.toString().replaceFirst("Exception: ", ""),
          );
        }
        break;
    }
  }

  void _openAppointmentDetails(AppointmentModel appointment) {
    AppointmentDetailsBottomSheet.show(
      context,
      appointment: appointment,
      actions: AppointmentActionService.actions(appointment: appointment),
      onAction: (action) async {
        await _handleAppointmentAction(action, appointment);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final state = ref.watch(appointmentProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Appointments")),
      body: NetworkGuard(
        child: state.when(
          loading: () => const AppointmentLoading(),

          error: (error, stackTrace) {
            return ErrorState(
              title: 'Something went wrong',
              message: error.toString(),
              onRetry: () async {
                await ref.read(appointmentProvider.notifier).refresh();
              },
            );
          },

          data: (page) {
            return RefreshIndicator(
              onRefresh: () async {
                await ref.read(appointmentProvider.notifier).refresh();
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(AppSpacing.screenPadding),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        AppointmentHeader(
                          totalAppointments: page.totalAppointments,
                          upcomingAppointments: page.upcomingAppointments,
                          onCreateSlot: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const SlotsScreen(
                                  initiallyShowCreate: true,
                                ),
                              ),
                            );
                          },
                          onManageSlots: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const SlotsScreen(
                                  initiallyShowCreate: false,
                                ),
                              ),
                            );
                          },
                        ),

                        SizedBox(height: AppSize.h(20)),

                        AppointmentSearchBar(
                          onChanged: (value) {
                            ref
                                .read(appointmentProvider.notifier)
                                .search(value);
                          },
                        ),

                        SizedBox(height: AppSize.h(20)),

                        AppointmentFilterTabs(
                          selectedFilter: page.selectedFilter,
                          onChanged: (filter) {
                            ref
                                .read(appointmentProvider.notifier)
                                .changeFilter(filter);
                          },
                        ),

                        SizedBox(height: AppSize.h(20)),
                      ]),
                    ),
                  ),

                  if (page.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: AppointmentEmptyState(),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenPadding,
                      ),
                      sliver: SliverList.builder(
                        itemCount: page.filteredCount,
                        itemBuilder: (context, index) {
                          final appointment = page.filteredAppointments[index];

                          return AppointmentCard(
                            appointment: appointment,

                            onTap: () {
                              _openAppointmentDetails(appointment);
                            },

                            onAction: (action) async {
                              await _handleAppointmentAction(
                                action,
                                appointment,
                              );
                            },
                          );
                        },
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
