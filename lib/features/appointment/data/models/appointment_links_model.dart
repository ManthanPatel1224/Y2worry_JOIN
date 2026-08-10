class AppointmentLinksModel {
  const AppointmentLinksModel({
    required this.first,
    required this.last,
    required this.previous,
    required this.next,
  });

  final String? first;
  final String? last;
  final String? previous;
  final String? next;

  factory AppointmentLinksModel.fromJson(Map<String, dynamic> json) {
    return AppointmentLinksModel(
      first: json['first'] as String?,
      last: json['last'] as String?,
      previous: json['prev'] as String?,
      next: json['next'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'first': first, 'last': last, 'prev': previous, 'next': next};
  }
}
