import '../../data/models/appointment_filter.dart';
import '../../data/models/appointment_meta_model.dart';
import '../../data/models/appointment_model.dart';
import '../../data/models/appointment_status.dart';

class AppointmentState {
  const AppointmentState({
    this.appointments = const [],
    this.filteredAppointments = const [],
    this.selectedFilter = AppointmentFilter.all,
    this.searchQuery = '',
    this.meta,
    this.errorMessage,
    this.isLoading = false,
    this.isRefreshing = false,
    this.isLoadingMore = false,
    this.hasNextPage = false,
  });

  /// Original data from API
  final List<AppointmentModel> appointments;

  /// Data after applying search & filter
  final List<AppointmentModel> filteredAppointments;

  /// Selected filter
  final AppointmentFilter selectedFilter;

  /// Search text
  final String searchQuery;

  /// Pagination metadata
  final AppointmentMetaModel? meta;

  /// Error message
  final String? errorMessage;

  /// Loading states
  final bool isLoading;

  final bool isRefreshing;

  final bool isLoadingMore;

  /// Pagination
  final bool hasNextPage;

  //==================================================
  // Convenience Getters
  //==================================================

  bool get isEmpty => filteredAppointments.isEmpty;

  bool get isNotEmpty => filteredAppointments.isNotEmpty;

  int get totalAppointments => appointments.length;

  int get filteredCount => filteredAppointments.length;

  int get upcomingAppointments =>
      appointments.where((e) => e.status.isConfirmed).length;

  AppointmentState copyWith({
    List<AppointmentModel>? appointments,
    List<AppointmentModel>? filteredAppointments,
    AppointmentFilter? selectedFilter,
    String? searchQuery,
    AppointmentMetaModel? meta,
    String? errorMessage,
    bool? isLoading,
    bool? isRefreshing,
    bool? isLoadingMore,
    bool? hasNextPage,
  }) {
    return AppointmentState(
      appointments: appointments ?? this.appointments,
      filteredAppointments: filteredAppointments ?? this.filteredAppointments,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      meta: meta ?? this.meta,
      errorMessage: errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasNextPage: hasNextPage ?? this.hasNextPage,
    );
  }
}
