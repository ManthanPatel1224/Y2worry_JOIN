import 'appointment_model.dart';
import 'dashboard_stat_model.dart';
import 'pagination_model.dart';
import 'subscription_model.dart';

class DashboardModel {
  const DashboardModel({
    required this.stats,
    required this.subscription,
    required this.activeFilter,
    required this.appointments,
    required this.pagination,
  });

  final DashboardStatModel stats;

  final SubscriptionModel subscription;

  final String activeFilter;

  final List<AppointmentModel> appointments;

  final PaginationModel pagination;

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      stats: DashboardStatModel.fromJson(json['stats'] ?? {}),

      subscription: SubscriptionModel.fromJson(json['subscription'] ?? {}),

      activeFilter: json['active_filter'] ?? 'today',

      appointments: (json['appointments'] as List<dynamic>? ?? [])
          .map((e) => AppointmentModel.fromJson(e))
          .toList(),

      pagination: PaginationModel.fromJson(json['pagination'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stats': stats.toJson(),
      'subscription': subscription.toJson(),
      'active_filter': activeFilter,
      'appointments': appointments.map((e) => e.toJson()).toList(),
      'pagination': pagination.toJson(),
    };
  }

  bool get hasAppointments => appointments.isNotEmpty;

  bool get hasNoAppointments => appointments.isEmpty;
}
