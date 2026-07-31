class DashboardStatModel {
  const DashboardStatModel({
    required this.todayAppointments,
    required this.totalPatients,
    required this.monthEarnings,
    required this.rating,
  });

  final int todayAppointments;
  final int totalPatients;
  final int monthEarnings;
  final double rating;

  factory DashboardStatModel.fromJson(Map<String, dynamic> json) {
    return DashboardStatModel(
      todayAppointments: json['today_appointments'] ?? 0,
      totalPatients: json['total_patients'] ?? 0,
      monthEarnings: json['month_earnings'] ?? 0,
      rating: (json['rating'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'today_appointments': todayAppointments,
      'total_patients': totalPatients,
      'month_earnings': monthEarnings,
      'rating': rating,
    };
  }
}
