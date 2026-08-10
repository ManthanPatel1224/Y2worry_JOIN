import '../../data/models/availability_model.dart';
import '../../data/models/custom_date_slot_item.dart';
import '../../data/models/regular_slot_item.dart';
import '../../data/models/weekly_slot_item.dart';


class AvailabilityState {
  const AvailabilityState({
    required this.regularSlots,
    required this.weeklySlots,
    required this.customDateSlots,
  });

  const AvailabilityState.empty()
      : regularSlots = const [],
        weeklySlots = const [],
        customDateSlots = const [];

  final List<RegularSlotItem> regularSlots;
  final List<WeeklySlotItem> weeklySlots;
  final List<CustomDateSlotItem> customDateSlots;

  factory AvailabilityState.fromApi(
      List<AvailabilityModel> availabilities,
      ) {
    final regular = <RegularSlotItem>[];
    final weekly = <WeeklySlotItem>[];
    final customDate = <CustomDateSlotItem>[];

    for (final availability in availabilities) {
      switch (availability.slotType) {
        case 'regular':
          regular.add(
            RegularSlotItem.fromApi(availability),
          );
          break;

        case 'weekly':
          weekly.add(
            WeeklySlotItem.fromApi(availability),
          );
          break;

        case 'custom':
          if (availability.date != null) {
            customDate.add(
              CustomDateSlotItem.fromApi(availability),
            );
          }
          break;
      }
    }

    return AvailabilityState(
      regularSlots: regular,
      weeklySlots: weekly,
      customDateSlots: customDate,
    );
  }
}