class CreateAvailabilityRequest {
  const CreateAvailabilityRequest({
    required this.slotType,
    this.dayOfWeek,
    this.date,
    required this.startTime,
    required this.endTime,
    required this.slotDuration,
    this.selectedSlots,
  });

  final String slotType;

  /// Sunday = 0
  /// Monday = 1
  /// Tuesday = 2
  /// Wednesday = 3
  /// Thursday = 4
  /// Friday = 5
  /// Saturday = 6
  final int? dayOfWeek;

  /// Required for custom date availability.
  /// Format: yyyy-MM-dd
  final String? date;

  /// Format: HH:mm
  final String startTime;

  /// Format: HH:mm
  final String endTime;

  /// Minimum: 5 minutes.
  final int slotDuration;

  /// Optional selected slots.
  ///
  /// Example:
  /// [
  ///   {
  ///     "start_time": "09:00",
  ///     "end_time": "09:30"
  ///   }
  /// ]
  final List<SelectedSlotRequest>? selectedSlots;

  Map<String, dynamic> toJson() {
    return {
      'slot_type': slotType,
      if (dayOfWeek != null)
        'day_of_week': dayOfWeek,
      if (date != null) 'date': date,
      'start_time': startTime,
      'end_time': endTime,
      'slot_duration': slotDuration,
      if (selectedSlots != null)
        'selected_slots': selectedSlots!
            .map((slot) => slot.toJson())
            .toList(),
    };
  }
}

class SelectedSlotRequest {
  const SelectedSlotRequest({
    required this.startTime,
    required this.endTime,
  });

  /// Format: HH:mm
  final String startTime;

  /// Format: HH:mm
  final String endTime;

  Map<String, dynamic> toJson() {
    return {
      'start_time': startTime,
      'end_time': endTime,
    };
  }
}