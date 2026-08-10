import '../../data/models/availability_model.dart';

class CustomDateSlotItem {
  const CustomDateSlotItem({
    required this.dateLabel,
    required this.day,
    required this.month,
    required this.timeRange,
    required this.durationMinutes,
    required this.isAvailable,
  });

  final String dateLabel;
  final String day;
  final String month;
  final String timeRange;
  final int durationMinutes;
  final bool isAvailable;

  factory CustomDateSlotItem.fromApi(
      AvailabilityModel availability,
      ) {
    final date = DateTime.parse(availability.date!);

    return CustomDateSlotItem(
      dateLabel: _formatDateLabel(date),
      day: date.day.toString(),
      month: _monthName(date.month),
      timeRange: _formatTimeRange(
        availability.startTime,
        availability.endTime,
      ),
      durationMinutes: availability.slotDuration,
      isAvailable: availability.isAvailable ?? true,
    );
  }

  static String _formatDateLabel(DateTime date) {
    return '${_weekdayName(date.weekday)}, '
        '${_monthName(date.month)} ${date.day}';
  }

  static String _weekdayName(int weekday) {
    switch (weekday) {
      case DateTime.monday:
        return 'Monday';
      case DateTime.tuesday:
        return 'Tuesday';
      case DateTime.wednesday:
        return 'Wednesday';
      case DateTime.thursday:
        return 'Thursday';
      case DateTime.friday:
        return 'Friday';
      case DateTime.saturday:
        return 'Saturday';
      case DateTime.sunday:
        return 'Sunday';
      default:
        return '';
    }
  }

  static String _monthName(int month) {
    switch (month) {
      case 1:
        return 'Jan';
      case 2:
        return 'Feb';
      case 3:
        return 'Mar';
      case 4:
        return 'Apr';
      case 5:
        return 'May';
      case 6:
        return 'Jun';
      case 7:
        return 'Jul';
      case 8:
        return 'Aug';
      case 9:
        return 'Sep';
      case 10:
        return 'Oct';
      case 11:
        return 'Nov';
      case 12:
        return 'Dec';
      default:
        return '';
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