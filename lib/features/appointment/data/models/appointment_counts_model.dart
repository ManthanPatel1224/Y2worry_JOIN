class AppointmentCountsModel {
  const AppointmentCountsModel({
    required this.all,
    required this.upcoming,
    required this.ongoing,
    required this.completed,
    required this.cancelled,
  });

  final int all;
  final int upcoming;
  final int ongoing;
  final int completed;
  final int cancelled;

  factory AppointmentCountsModel.fromJson(Map<String, dynamic> json) {
    return AppointmentCountsModel(
      all: json['all'] ?? 0,
      upcoming: json['upcoming'] ?? 0,
      ongoing: json['ongoing'] ?? 0,
      completed: json['completed'] ?? 0,
      cancelled: json['cancelled'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'all': all,
      'upcoming': upcoming,
      'ongoing': ongoing,
      'completed': completed,
      'cancelled': cancelled,
    };
  }
}
