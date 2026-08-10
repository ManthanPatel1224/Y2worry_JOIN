import 'appointment_links_model.dart';
import 'appointment_meta_model.dart';
import 'appointment_model.dart';

class AppointmentPageModel {
  const AppointmentPageModel({
    required this.appointments,
    required this.links,
    required this.meta,
  });

  final List<AppointmentModel> appointments;

  final AppointmentLinksModel links;

  final AppointmentMetaModel meta;

  bool get isEmpty => appointments.isEmpty;

  bool get isNotEmpty => appointments.isNotEmpty;

  factory AppointmentPageModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AppointmentPageModel(
      appointments: (json['data'] as List? ?? [])
          .map(
            (e) => AppointmentModel.fromJson(
          e as Map<String, dynamic>,
        ),
      )
          .toList(),

      links: AppointmentLinksModel.fromJson(
        json['links'] ?? {},
      ),

      meta: AppointmentMetaModel.fromJson(
        json['meta'] ?? {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': appointments
          .map(
            (e) => e.toJson(),
      )
          .toList(),

      'links': links.toJson(),

      'meta': meta.toJson(),
    };
  }
}