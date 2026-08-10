import '../../data/models/availability_model.dart';

class RegularSlotItem {
  const RegularSlotItem({
    required this.timeRange,
    required this.durationMinutes,
    required this.isAvailable,
  });

  final String timeRange;
  final int durationMinutes;
  final bool isAvailable;

  factory RegularSlotItem.fromApi(
      AvailabilityModel availability,
      ) {
    return RegularSlotItem(
      timeRange: _formatTimeRange(
        availability.startTime,
        availability.endTime,
      ),
      durationMinutes: availability.slotDuration,
      isAvailable: availability.isAvailable ?? true,
    );
  }

  static String _formatTimeRange(
      String startTime,
      String endTime,
      ) {
    return '${_formatTime(startTime)} - ${_formatTime(endTime)}';
  }

  static String _formatTime(String value) {
    final parts = value.split(':');

    if (parts.length < 2) {
      return value;
    }

    final hour = int.tryParse(parts[0]);

    if (hour == null) {
      return value;
    }

    final minute = parts[1];

    final period = hour >= 12 ? 'PM' : 'AM';

    final displayHour = hour % 12 == 0 ? 12 : hour % 12;

    return '$displayHour:$minute $period';
  }
}