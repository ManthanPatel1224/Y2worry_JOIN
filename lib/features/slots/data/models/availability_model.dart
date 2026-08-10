class AvailabilityModel {
  const AvailabilityModel({
    required this.id,
    required this.professionalId,
    required this.slotType,
    this.dayOfWeek,
    this.date,
    required this.startTime,
    required this.endTime,
    required this.slotDuration,
    this.isAvailable,
    this.slotStatus,
  });

  final int id;
  final int professionalId;
  final String slotType;

  /// Sunday = 0
  /// Monday = 1
  /// Tuesday = 2
  /// Wednesday = 3
  /// Thursday = 4
  /// Friday = 5
  /// Saturday = 6
  final int? dayOfWeek;

  /// Format: yyyy-MM-dd
  final String? date;

  /// Format returned by API: HH:mm:ss
  final String startTime;

  /// Format returned by API: HH:mm:ss
  final String endTime;

  final int slotDuration;

  final bool? isAvailable;
  final String? slotStatus;

  factory AvailabilityModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AvailabilityModel(
      id: json['id'] as int,
      professionalId:
      json['professional_id'] as int,
      slotType:
      json['slot_type'] as String,
      dayOfWeek:
      json['day_of_week'] as int?,
      date:
      json['date'] as String?,
      startTime:
      json['start_time'] as String,
      endTime:
      json['end_time'] as String,
      slotDuration:
      json['slot_duration'] as int,
      isAvailable:
      json['is_available'] as bool?,
      slotStatus:
      json['slot_status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'professional_id': professionalId,
      'slot_type': slotType,
      'day_of_week': dayOfWeek,
      'date': date,
      'start_time': startTime,
      'end_time': endTime,
      'slot_duration': slotDuration,
      'is_available': isAvailable,
      'slot_status': slotStatus,
    };
  }
}