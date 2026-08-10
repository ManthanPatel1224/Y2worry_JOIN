import 'appointment_counts_model.dart';

class AppointmentMetaModel {
  const AppointmentMetaModel({
    required this.currentPage,
    required this.from,
    required this.lastPage,
    required this.path,
    required this.perPage,
    required this.to,
    required this.total,
    required this.counts,
  });

  final int currentPage;
  final int? from;
  final int lastPage;
  final String path;
  final int perPage;
  final int? to;
  final int total;
  final AppointmentCountsModel counts;

  bool get hasNextPage => currentPage < lastPage;

  bool get hasPreviousPage => currentPage > 1;

  factory AppointmentMetaModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AppointmentMetaModel(
      currentPage: json['current_page'] ?? 1,
      from: json['from'],
      lastPage: json['last_page'] ?? 1,
      path: json['path'] ?? '',
      perPage: json['per_page'] ?? 15,
      to: json['to'],
      total: json['total'] ?? 0,
      counts: AppointmentCountsModel.fromJson(
        json['counts'] ?? {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'from': from,
      'last_page': lastPage,
      'path': path,
      'per_page': perPage,
      'to': to,
      'total': total,
      'counts': counts.toJson(),
    };
  }
}