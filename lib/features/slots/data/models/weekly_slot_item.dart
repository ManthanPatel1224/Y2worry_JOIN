import '../../data/models/availability_model.dart';

class WeeklySlotItem {
  const WeeklySlotItem({
    required this.day,
    required this.timeRange,
    required this.durationMinutes,
    required this.isAvailable,
  });

  final String day;
  final String timeRange;
  final int durationMinutes;
  final bool isAvailable;

  factory WeeklySlotItem.fromApi(
      AvailabilityModel availability,
      ) {
    return WeeklySlotItem(
      day: _dayName(availability.dayOfWeek),
      timeRange: _formatTimeRange(
        availability.startTime,
        availability.endTime,
      ),
      durationMinutes: availability.slotDuration,
      isAvailable: availability.isAvailable ?? true,
    );
  }

  static String _dayName(int? dayOfWeek) {
    switch (dayOfWeek) {
      case 0:
        return 'Sunday';
      case 1:
        return 'Monday';
      case 2:
        return 'Tuesday';
      case 3:
        return 'Wednesday';
      case 4:
        return 'Thursday';
      case 5:
        return 'Friday';
      case 6:
        return 'Saturday';
      default:
        return 'Unknown';
    }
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