import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/connectivity/network_guard.dart';
import '../../../../core/state/error_state.dart';
import '../providers/appointment_provider.dart';
import 'appointment_empty_state.dart';
import 'appointment_loading.dart';

class AppointmentBody extends ConsumerWidget {
  const AppointmentBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appointmentState = ref.watch(appointmentProvider);

    return NetworkGuard(
      child: appointmentState.when(
        loading: () => const AppointmentLoading(),

        error: (error, stackTrace) => ErrorState(
          title: "Something went wrong",
          message: error.toString(),
          onRetry: () async {
            await ref.read(appointmentProvider.notifier).refresh();
          },
        ),

        data: (page) {
          if (page.isEmpty) {
            return const AppointmentEmptyState();
          }

          return const Center(child: Text("Appointment List Coming Soon"));
        },
      ),
    );
  }
}
