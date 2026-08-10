import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../data/models/appointment_filter.dart';
import '../../data/models/appointment_model.dart';
import '../../data/models/appointment_status.dart';
import '../../data/repository/appointment_repository.dart';
import '../state/appointment_state.dart';

final appointmentRepositoryProvider = Provider<AppointmentRepository>((ref) {
  return getIt<AppointmentRepository>();
});

final appointmentProvider =
    AsyncNotifierProvider<AppointmentNotifier, AppointmentState>(
      AppointmentNotifier.new,
    );

class AppointmentNotifier extends AsyncNotifier<AppointmentState> {
  AppointmentRepository get _repository =>
      ref.read(appointmentRepositoryProvider);

  @override
  Future<AppointmentState> build() async {
    final page = await _repository.getAppointments();

    final appointments = _sortAppointments(page.appointments);

    return AppointmentState(
      appointments: appointments,
      filteredAppointments: appointments,
      meta: page.meta,
      hasNextPage: page.meta.hasNextPage,
    );
  }

  Future<void> confirmAppointment({required int appointmentId}) async {
    await _repository.confirmAppointment(appointmentId: appointmentId);

    await refresh();
  }

  Future<void> rejectAppointment({required int appointmentId}) async {
    await _repository.rejectAppointment(appointmentId: appointmentId);

    await refresh();
  }

  Future<void> startAppointment({required int appointmentId}) async {
    await _repository.startAppointment(appointmentId: appointmentId);

    await refresh();
  }

  Future<void> completeAppointment({required int appointmentId}) async {
    await _repository.completeAppointment(appointmentId: appointmentId);

    await refresh();
  }

  List<AppointmentModel> _sortAppointments(
    List<AppointmentModel> appointments,
  ) {
    final sorted = List<AppointmentModel>.from(appointments);

    sorted.sort((a, b) {
      // 1. Newest booking request first
      final createdCompare = (b.createdAt ?? DateTime(1900)).compareTo(
        a.createdAt ?? DateTime(1900),
      );

      if (createdCompare != 0) {
        return createdCompare;
      }

      // 2. If booked at the same time,
      //    earlier appointment date first.
      return (a.appointmentDate ?? DateTime(9999)).compareTo(
        b.appointmentDate ?? DateTime(9999),
      );
    });

    return sorted;
  }

  Future<void> refresh() async {
    try {
      final page = await _repository.getAppointments();

      final appointments = _sortAppointments(page.appointments);

      state = AsyncData(
        AppointmentState(
          appointments: appointments,
          filteredAppointments: _applyFilters(
            appointments: appointments,
            filter: state.value?.selectedFilter ?? AppointmentFilter.all,
            query: state.value?.searchQuery ?? '',
          ),
          selectedFilter: state.value?.selectedFilter ?? AppointmentFilter.all,
          searchQuery: state.value?.searchQuery ?? '',
          meta: page.meta,
          hasNextPage: page.meta.hasNextPage,
        ),
      );
    } catch (e, stack) {
      debugPrint("REFRESH ERROR => $e");
      debugPrint(stack.toString());

      rethrow;
    }
  }

  void changeFilter(AppointmentFilter filter) {
    final current = state.value;

    if (current == null) return;

    state = AsyncData(
      current.copyWith(
        selectedFilter: filter,
        filteredAppointments: _applyFilters(
          appointments: current.appointments,
          filter: filter,
          query: current.searchQuery,
        ),
      ),
    );
  }

  void search(String query) {
    final current = state.value;

    if (current == null) return;

    state = AsyncData(
      current.copyWith(
        searchQuery: query,
        filteredAppointments: _applyFilters(
          appointments: current.appointments,
          filter: current.selectedFilter,
          query: query,
        ),
      ),
    );
  }

  List<AppointmentModel> _applyFilters({
    required List<AppointmentModel> appointments,
    required AppointmentFilter filter,
    required String query,
  }) {
    Iterable<AppointmentModel> items = appointments;

    if (query.trim().isNotEmpty) {
      final value = query.toLowerCase();

      items = items.where((appointment) {
        return appointment.bookingName.toLowerCase().contains(value) ||
            appointment.bookingPhone.toLowerCase().contains(value) ||
            appointment.professional.user.name.toLowerCase().contains(value);
      });
    }

    switch (filter) {
      case AppointmentFilter.all:
        break;

      case AppointmentFilter.upcoming:
        items = items.where((e) => e.status.isConfirmed);
        break;

      case AppointmentFilter.ongoing:
        items = items.where((e) => e.status.isInProgress);
        break;

      case AppointmentFilter.completed:
        items = items.where((e) => e.status.isCompleted);
        break;

      case AppointmentFilter.cancelled:
        items = items.where((e) => e.status.isCancelled || e.status.isNoShow);
        break;
    }

    return items.toList();
  }
}
