import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_size.dart';
import '../../data/models/create_availability_request.dart';
import '../providers/availability_provider.dart';

enum AvailabilityType {
  regular,
  weekly,
  customDate,
}

class AvailabilityForm extends ConsumerStatefulWidget {
  const AvailabilityForm({
    super.key,
    required this.onClose,
    this.onSave,
  });

  final VoidCallback onClose;
  final VoidCallback? onSave;

  @override
  ConsumerState<AvailabilityForm> createState() =>
      _AvailabilityFormState();
}

class _AvailabilityFormState
    extends ConsumerState<AvailabilityForm> {
  // ==================================================
  // State
  // ==================================================

  AvailabilityType _availabilityType =
      AvailabilityType.regular;

  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  int _duration = 30;

  DateTime? _selectedDate;

  /// Sunday = 0
  /// Monday = 1
  /// Tuesday = 2
  /// Wednesday = 3
  /// Thursday = 4
  /// Friday = 5
  /// Saturday = 6
  int? _selectedWeekday;

  final Set<int> _selectedSlots = {};

  // ==================================================
  // Constants
  // ==================================================

  static const List<int> _durations = [
    15,
    30,
    45,
    60,
  ];

  static const List<_WeekdayOption> _weekdays = [
    _WeekdayOption(
      value: 0,
      label: 'Sunday',
    ),
    _WeekdayOption(
      value: 1,
      label: 'Monday',
    ),
    _WeekdayOption(
      value: 2,
      label: 'Tuesday',
    ),
    _WeekdayOption(
      value: 3,
      label: 'Wednesday',
    ),
    _WeekdayOption(
      value: 4,
      label: 'Thursday',
    ),
    _WeekdayOption(
      value: 5,
      label: 'Friday',
    ),
    _WeekdayOption(
      value: 6,
      label: 'Saturday',
    ),
  ];

  // ==================================================
  // Time Picker
  // ==================================================

  Future<void> _pickStartTime() async {
    FocusScope.of(context).unfocus();

    final picked = await showTimePicker(
      context: context,
      initialTime:
      _startTime ??
          const TimeOfDay(
            hour: 9,
            minute: 0,
          ),
    );

    if (picked == null) {
      return;
    }

    if (_endTime != null &&
        _timeToMinutes(picked) >=
            _timeToMinutes(_endTime!)) {
      setState(() {
        _startTime = picked;
        _endTime = null;
        _selectedSlots.clear();
      });

      _showMessage(
        'End time has been cleared because it must be after start time.',
      );

      return;
    }

    setState(() {
      _startTime = picked;
      _selectedSlots.clear();
    });
  }

  Future<void> _pickEndTime() async {
    FocusScope.of(context).unfocus();

    final initialTime =
        _endTime ??
            (_startTime == null
                ? const TimeOfDay(
              hour: 17,
              minute: 0,
            )
                : _minutesToTimeOfDay(
              _timeToMinutes(_startTime!) +
                  _duration,
            ));

    final picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

    if (picked == null) {
      return;
    }

    if (_startTime != null &&
        _timeToMinutes(picked) <=
            _timeToMinutes(_startTime!)) {
      _showMessage(
        'End time must be after start time.',
      );
      return;
    }

    setState(() {
      _endTime = picked;
      _selectedSlots.clear();
    });
  }

  // ==================================================
  // Date Picker
  // ==================================================

  Future<void> _pickDate() async {
    FocusScope.of(context).unfocus();

    final now = DateTime.now();

    final firstDate = _dateOnly(now);

    final lastDate = DateTime(
      now.year + 2,
      now.month,
      now.day,
    );

    final initialDate =
    _selectedDate != null &&
        !_selectedDate!.isBefore(firstDate) &&
        !_selectedDate!.isAfter(lastDate)
        ? _dateOnly(_selectedDate!)
        : firstDate;

    final pickedDate = await showDialog<DateTime>(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return _AvailabilityDatePickerDialog(
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );
      },
    );

    if (pickedDate == null) {
      return;
    }

    setState(() {
      _selectedDate = pickedDate;
    });
  }

  // ==================================================
  // Availability Type
  // ==================================================

  void _changeAvailabilityType(
      AvailabilityType type,
      ) {
    setState(() {
      _availabilityType = type;
      _selectedWeekday = null;
      _selectedDate = null;
      _selectedSlots.clear();
    });
  }

  // ==================================================
  // Weekday Selector
  // ==================================================

  Future<void> _pickWeekday() async {
    FocusScope.of(context).unfocus();

    final selected =
    await showModalBottomSheet<int>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: false,
      builder: (_) {
        return _WeekdayPickerSheet(
          selectedValue: _selectedWeekday,
          weekdays: _weekdays,
        );
      },
    );

    if (selected == null) {
      return;
    }

    setState(() {
      _selectedWeekday = selected;
    });
  }

  // ==================================================
  // Duration Selector
  // ==================================================

  Future<void> _pickDuration() async {
    FocusScope.of(context).unfocus();

    final selected =
    await showModalBottomSheet<int>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return _DurationPickerSheet(
          selectedDuration: _duration,
          durations: _durations,
        );
      },
    );

    if (selected == null) {
      return;
    }

    setState(() {
      _duration = selected;
      _selectedSlots.clear();
    });
  }

  // ==================================================
  // Slot Selection
  // ==================================================

  void _toggleSlot(int index) {
    setState(() {
      if (_selectedSlots.contains(index)) {
        _selectedSlots.remove(index);
      } else {
        _selectedSlots.add(index);
      }
    });
  }

  void _selectAllSlots(
      List<_SlotTime> slots,
      ) {
    setState(() {
      _selectedSlots
        ..clear()
        ..addAll(
          List.generate(
            slots.length,
                (index) => index,
          ),
        );
    });
  }

  void _clearSlots() {
    setState(() {
      _selectedSlots.clear();
    });
  }

  // ==================================================
  // Generate Slots
  // ==================================================

  List<_SlotTime> _generateSlots() {
    if (_startTime == null ||
        _endTime == null) {
      return [];
    }

    final start =
    _timeToMinutes(_startTime!);

    final end =
    _timeToMinutes(_endTime!);

    if (end <= start) {
      return [];
    }

    final slots = <_SlotTime>[];

    var current = start;

    while (current + _duration <= end) {
      final slotEnd =
          current + _duration;

      slots.add(
        _SlotTime(
          startMinutes: current,
          endMinutes: slotEnd,
        ),
      );

      current = slotEnd;
    }

    return slots;
  }

  // ==================================================
  // Validation
  // ==================================================

  bool _validate() {
    if (_availabilityType ==
        AvailabilityType.weekly &&
        _selectedWeekday == null) {
      _showMessage(
        'Please select a weekday.',
      );
      return false;
    }

    if (_availabilityType ==
        AvailabilityType.customDate &&
        _selectedDate == null) {
      _showMessage(
        'Please select a date.',
      );
      return false;
    }

    if (_startTime == null) {
      _showMessage(
        'Please select a start time.',
      );
      return false;
    }

    if (_endTime == null) {
      _showMessage(
        'Please select an end time.',
      );
      return false;
    }

    if (_timeToMinutes(_endTime!) <=
        _timeToMinutes(_startTime!)) {
      _showMessage(
        'End time must be after start time.',
      );
      return false;
    }

    if (_duration < 5) {
      _showMessage(
        'Slot duration must be at least 5 minutes.',
      );
      return false;
    }

    final slots = _generateSlots();

    if (slots.isEmpty) {
      _showMessage(
        'No slots can be generated from the selected range.',
      );
      return false;
    }

    if (_selectedSlots.isEmpty) {
      _showMessage(
        'Please select at least one slot.',
      );
      return false;
    }

    return true;
  }

  // ==================================================
  // Build API Request
  // ==================================================

  CreateAvailabilityRequest _buildRequest() {
    final slots = _generateSlots();

    final selectedSlots =
    _selectedSlots.map((index) {
      final slot = slots[index];

      return SelectedSlotRequest(
        startTime: _formatApiTime(
          slot.startMinutes,
        ),
        endTime: _formatApiTime(
          slot.endMinutes,
        ),
      );
    }).toList();

    String slotType;

    switch (_availabilityType) {
      case AvailabilityType.regular:
        slotType = 'regular';
        break;

      case AvailabilityType.weekly:
        slotType = 'weekly';
        break;

      case AvailabilityType.customDate:
        slotType = 'custom';
        break;
    }

    return CreateAvailabilityRequest(
      slotType: slotType,
      dayOfWeek:
      _availabilityType ==
          AvailabilityType.weekly
          ? _selectedWeekday
          : null,
      date:
      _availabilityType ==
          AvailabilityType.customDate
          ? _formatApiDate(
        _selectedDate!,
      )
          : null,
      startTime: _formatApiTime(
        _timeToMinutes(_startTime!),
      ),
      endTime: _formatApiTime(
        _timeToMinutes(_endTime!),
      ),
      slotDuration: _duration,
      selectedSlots: selectedSlots,
    );
  }

  // ==================================================
  // Save
  // ==================================================

  Future<void> _handleSave() async {
    if (!_validate()) {
      return;
    }

    final request = _buildRequest();

    try {
      await ref
          .read(
        availabilityProvider.notifier,
      )
          .createAvailability(
        request: request,
      );

      if (!mounted) {
        return;
      }

      _showMessage(
        'Availability created successfully.',
      );

      widget.onSave?.call();

      widget.onClose();
    } catch (e) {
      if (!mounted) {
        return;
      }

      _showMessage(
        e
            .toString()
            .replaceFirst(
          'Exception: ',
          '',
        ),
      );
    }
  }

  // ==================================================
  // API Date / Time Formatting
  // ==================================================

  String _formatApiTime(int minutes) {
    final hour = minutes ~/ 60;
    final minute = minutes % 60;

    return '${hour.toString().padLeft(2, '0')}:'
        '${minute.toString().padLeft(2, '0')}';
  }

  String _formatApiDate(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  // ==================================================
  // Helpers
  // ==================================================

  int _timeToMinutes(
      TimeOfDay time,
      ) {
    return time.hour * 60 +
        time.minute;
  }

  TimeOfDay _minutesToTimeOfDay(
      int minutes,
      ) {
    return TimeOfDay(
      hour: minutes ~/ 60,
      minute: minutes % 60,
    );
  }

  DateTime _dateOnly(
      DateTime date,
      ) {
    return DateTime(
      date.year,
      date.month,
      date.day,
    );
  }

  String _formatTime(
      TimeOfDay? time,
      ) {
    if (time == null) {
      return 'Select';
    }

    return time.format(context);
  }

  String _formatDate(
      DateTime? date,
      ) {
    if (date == null) {
      return 'Select';
    }

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${months[date.month - 1]} '
        '${date.day}, '
        '${date.year}';
  }

  String _formatSlotTime(
      int minutes,
      ) {
    return _minutesToTimeOfDay(
      minutes,
    ).format(context);
  }

  String _weekdayName() {
    if (_selectedWeekday == null) {
      return 'Select';
    }

    return _weekdays
        .firstWhere(
          (day) =>
      day.value ==
          _selectedWeekday,
    )
        .label;
  }

  void _showMessage(
      String message,
      ) {
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior:
          SnackBarBehavior.floating,
        ),
      );
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(
      BuildContext context,
      ) {
    final slots = _generateSlots();

    final availabilityState =
    ref.watch(availabilityProvider);

    final isSaving =
        availabilityState.isLoading;

    return Container(
      width: double.infinity,
      padding:
      EdgeInsets.all(AppSize.w(18)),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .surface,
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _buildHeader(context),

          SizedBox(
            height: AppSize.h(20),
          ),

          _AvailabilityTypeSelector(
            selectedType:
            _availabilityType,
            onChanged:
            _changeAvailabilityType,
          ),

          SizedBox(
            height: AppSize.h(20),
          ),

          _buildConfigurationFields(
            context,
            isSaving: isSaving,
          ),

          if (slots.isNotEmpty) ...[
            SizedBox(
              height: AppSize.h(20),
            ),
            _buildSlotSelection(
              context,
              slots,
            ),
          ],
        ],
      ),
    );
  }

  // ==================================================
  // Header
  // ==================================================

  Widget _buildHeader(
      BuildContext context,
      ) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                'Add Availability',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(
                  fontWeight:
                  FontWeight.w700,
                ),
              ),
              SizedBox(
                height: AppSize.h(4),
              ),
              Text(
                'Select type, start time, '
                    'end time, duration, and save.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(
                  color: AppColors
                      .textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        OutlinedButton.icon(
          onPressed:
          widget.onClose,
          icon: const Icon(
            Icons.close_rounded,
            size: 18,
          ),
          label: const Text('Close'),
          style:
          OutlinedButton.styleFrom(
            minimumSize:
            const Size(0, 44),
            padding:
            const EdgeInsets
                .symmetric(
              horizontal: 14,
            ),
            shape:
            RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(
                12,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ==================================================
  // Configuration
  // ==================================================

  Widget _buildConfigurationFields(
      BuildContext context, {
        required bool isSaving,
      }) {
    return LayoutBuilder(
      builder: (
          context,
          constraints,
          ) {
        final isWide =
            constraints.maxWidth >= 700;

        if (isWide) {
          return _buildWideConfiguration(
            context,
            isSaving: isSaving,
          );
        }

        return _buildMobileConfiguration(
          context,
          isSaving: isSaving,
        );
      },
    );
  }

  // ==================================================
  // Wide Configuration
  // ==================================================

  Widget _buildWideConfiguration(
      BuildContext context, {
        required bool isSaving,
      }) {
    final conditionalField =
    _buildConditionalField();

    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.end,
      children: [
        if (conditionalField != null) ...[
          Expanded(
            child: conditionalField,
          ),
          SizedBox(
            width: AppSize.w(12),
          ),
        ],

        Expanded(
          child: _buildTimeField(
            title: 'Start Time',
            value:
            _formatTime(_startTime),
            icon:
            Icons.access_time_rounded,
            onTap: isSaving
                ? null
                : _pickStartTime,
          ),
        ),

        SizedBox(
          width: AppSize.w(12),
        ),

        Expanded(
          child: _buildTimeField(
            title: 'End Time',
            value:
            _formatTime(_endTime),
            icon:
            Icons.access_time_rounded,
            onTap: isSaving
                ? null
                : _pickEndTime,
          ),
        ),

        SizedBox(
          width: AppSize.w(12),
        ),

        Expanded(
          child: _buildDurationField(
            isSaving: isSaving,
          ),
        ),

        SizedBox(
          width: AppSize.w(12),
        ),

        _buildSaveButton(
          isSaving: isSaving,
        ),
      ],
    );
  }

  // ==================================================
  // Mobile Configuration
  // ==================================================

  Widget _buildMobileConfiguration(
      BuildContext context, {
        required bool isSaving,
      }) {
    final conditionalField =
    _buildConditionalField();

    final isCustomDate =
        _availabilityType ==
            AvailabilityType.customDate;

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.stretch,
      children: [
        if (conditionalField != null) ...[
          conditionalField,
          SizedBox(
            height: AppSize.h(
              isCustomDate ? 12 : 18,
            ),
          ),
        ],

        Row(
          children: [
            Expanded(
              child: _buildTimeField(
                title: 'Start Time',
                value:
                _formatTime(_startTime),
                icon:
                Icons.access_time_rounded,
                onTap: isSaving
                    ? null
                    : _pickStartTime,
              ),
            ),

            SizedBox(
              width: AppSize.w(14),
            ),

            Expanded(
              child: _buildTimeField(
                title: 'End Time',
                value:
                _formatTime(_endTime),
                icon:
                Icons.access_time_rounded,
                onTap: isSaving
                    ? null
                    : _pickEndTime,
              ),
            ),
          ],
        ),

        SizedBox(
          height: AppSize.h(
            isCustomDate ? 14 : 18,
          ),
        ),

        Row(
          crossAxisAlignment:
          CrossAxisAlignment.end,
          children: [
            Expanded(
              child:
              _buildDurationField(
                isSaving: isSaving,
              ),
            ),

            SizedBox(
              width: AppSize.w(14),
            ),

            Expanded(
              child: _buildSaveButton(
                expanded: true,
                isSaving: isSaving,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ==================================================
  // Conditional Field
  // ==================================================

  Widget? _buildConditionalField() {
    switch (_availabilityType) {
      case AvailabilityType.regular:
        return null;

      case AvailabilityType.weekly:
        return _buildWeekdayField();

      case AvailabilityType.customDate:
        return _buildDateField();
    }
  }

  // ==================================================
  // Weekday
  // ==================================================

  Widget _buildWeekdayField() {
    return _SelectionField(
      title: 'Weekday',
      value: _weekdayName(),
      icon:
      Icons.calendar_view_week_rounded,
      onTap: _pickWeekday,
    );
  }

  // ==================================================
  // Date
  // ==================================================

  Widget _buildDateField() {
    return _SelectionField(
      title: 'Date',
      value: _formatDate(
        _selectedDate,
      ),
      icon:
      Icons.calendar_month_rounded,
      onTap: _pickDate,
    );
  }

  // ==================================================
  // Duration
  // ==================================================

  Widget _buildDurationField({
    required bool isSaving,
  }) {
    return _SelectionField(
      title: 'Duration',
      value: '$_duration min',
      icon: Icons.timer_outlined,
      onTap: isSaving
          ? null
          : _pickDuration,
      showSparkle: false,
    );
  }

  // ==================================================
  // Time Field
  // ==================================================

  Widget _buildTimeField({
    required String title,
    required String value,
    required IconData icon,
    required VoidCallback? onTap,
  }) {
    return _SelectionField(
      title: title,
      value: value,
      icon: icon,
      onTap: onTap,
      showSparkle: true,
    );
  }

  // ==================================================
  // Save Button
  // ==================================================

  Widget _buildSaveButton({
    bool expanded = false,
    required bool isSaving,
  }) {
    return SizedBox(
      height: 50,
      child: FilledButton.icon(
        onPressed:
        isSaving ? null : _handleSave,
        icon: isSaving
            ? const SizedBox(
          width: 18,
          height: 18,
          child:
          CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.white,
          ),
        )
            : const Icon(
          Icons
              .check_circle_outline_rounded,
          size: 18,
        ),
        label: Text(
          isSaving ? 'Saving...' : 'Save',
        ),
        style:
        FilledButton.styleFrom(
          backgroundColor:
          AppColors.primary,
          foregroundColor:
          Colors.white,
          padding:
          const EdgeInsets.symmetric(
            horizontal: 18,
          ),
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  // ==================================================
  // Select Slots
  // ==================================================

  Widget _buildSlotSelection(
      BuildContext context,
      List<_SlotTime> slots,
      ) {
    final allSelected =
        _selectedSlots.length ==
            slots.length;

    return Container(
      width: double.infinity,
      padding:
      EdgeInsets.all(AppSize.w(16)),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .surface
            .withOpacity(.55),
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (
                context,
                constraints,
                ) {
              final compact =
                  constraints.maxWidth <
                      560;

              if (compact) {
                return Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    _buildSlotTitle(
                      context,
                    ),
                    SizedBox(
                      height:
                      AppSize.h(12),
                    ),
                    _buildSlotActions(
                      slots,
                      allSelected,
                    ),
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(
                    child:
                    _buildSlotTitle(
                      context,
                    ),
                  ),
                  _buildSlotActions(
                    slots,
                    allSelected,
                  ),
                ],
              );
            },
          ),

          SizedBox(
            height: AppSize.h(16),
          ),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
            List.generate(
              slots.length,
                  (index) {
                final slot =
                slots[index];

                return _SlotChip(
                  label:
                  '${_formatSlotTime(slot.startMinutes)}'
                      ' - '
                      '${_formatSlotTime(slot.endMinutes)}',
                  selected:
                  _selectedSlots
                      .contains(index),
                  onTap: () =>
                      _toggleSlot(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // Slot Title
  // ==================================================

  Widget _buildSlotTitle(
      BuildContext context,
      ) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          'Select Slots to Create',
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(
            fontWeight:
            FontWeight.w700,
          ),
        ),
        SizedBox(
          height: AppSize.h(3),
        ),
        Text(
          'Choose the appointment slots '
              'you want to make available.',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(
            color:
            AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  // ==================================================
  // Slot Actions
  // ==================================================

  Widget _buildSlotActions(
      List<_SlotTime> slots,
      bool allSelected,
      ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment:
      WrapCrossAlignment.center,
      children: [
        _SmallActionButton(
          label: 'Select All',
          onPressed: allSelected
              ? null
              : () =>
              _selectAllSlots(
                slots,
              ),
        ),
        _SmallActionButton(
          label: 'Clear',
          onPressed:
          _selectedSlots.isEmpty
              ? null
              : _clearSlots,
        ),
        Container(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 9,
          ),
          decoration: BoxDecoration(
            color: AppColors.primary
                .withOpacity(.09),
            borderRadius:
            BorderRadius.circular(
              10,
            ),
          ),
          child: Text(
            '${_selectedSlots.length} selected / ${slots.length}',
            style: TextStyle(
              color:
              AppColors.primary,
              fontSize:
              AppSize.sp(11),
              fontWeight:
              FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

// ======================================================
// Selection Field
// ======================================================

class _SelectionField
    extends StatelessWidget {
  const _SelectionField({
    required this.title,
    required this.value,
    required this.icon,
    required this.onTap,
    this.showSparkle = false,
  });

  final String title;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;
  final bool showSparkle;

  @override
  Widget build(
      BuildContext context,
      ) {
    final isPlaceholder =
        value == 'Select';

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(
            fontWeight:
            FontWeight.w600,
          ),
        ),

        SizedBox(
          height: AppSize.h(7),
        ),

        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius:
            BorderRadius.circular(
              14,
            ),
            child: Container(
              height: 50,
              width: double.infinity,
              padding:
              const EdgeInsets
                  .symmetric(
                horizontal: 14,
              ),
              decoration:
              BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .surface,
                borderRadius:
                BorderRadius.circular(
                  14,
                ),
                border: Border.all(
                  color:
                  AppColors.border,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    color:
                    AppColors.primary,
                    size: 20,
                  ),

                  const SizedBox(
                    width: 10,
                  ),

                  Expanded(
                    child: Text(
                      value,
                      overflow:
                      TextOverflow
                          .ellipsis,
                      style: TextStyle(
                        color:
                        isPlaceholder
                            ? AppColors
                            .textSecondary
                            : Theme.of(
                          context,
                        )
                            .textTheme
                            .bodyLarge
                            ?.color,
                        fontSize:
                        AppSize.sp(
                          14,
                        ),
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                  ),

                  if (showSparkle)
                    const Icon(
                      Icons
                          .auto_awesome_rounded,
                      color:
                      AppColors.primary,
                      size: 17,
                    )
                  else
                    const Icon(
                      Icons
                          .keyboard_arrow_down_rounded,
                      color: AppColors
                          .textSecondary,
                      size: 20,
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ======================================================
// Availability Type Selector
// ======================================================

class _AvailabilityTypeSelector
    extends StatelessWidget {
  const _AvailabilityTypeSelector({
    required this.selectedType,
    required this.onChanged,
  });

  final AvailabilityType selectedType;
  final ValueChanged<
      AvailabilityType> onChanged;

  @override
  Widget build(
      BuildContext context,
      ) {
    return Row(
      children: [
        Expanded(
          child: _TypeOption(
            title: 'Regular',
            subtitle:
            'Repeat every day',
            selected:
            selectedType ==
                AvailabilityType
                    .regular,
            onTap: () => onChanged(
              AvailabilityType
                  .regular,
            ),
          ),
        ),

        SizedBox(
          width: AppSize.w(10),
        ),

        Expanded(
          child: _TypeOption(
            title: 'Weekly',
            subtitle:
            'Repeat on one weekday',
            selected:
            selectedType ==
                AvailabilityType
                    .weekly,
            onTap: () => onChanged(
              AvailabilityType
                  .weekly,
            ),
          ),
        ),

        SizedBox(
          width: AppSize.w(10),
        ),

        Expanded(
          child: _TypeOption(
            title: 'Custom Date',
            subtitle:
            'Apply on one date',
            selected:
            selectedType ==
                AvailabilityType
                    .customDate,
            onTap: () => onChanged(
              AvailabilityType
                  .customDate,
            ),
          ),
        ),
      ],
    );
  }
}

// ======================================================
// Type Option
// ======================================================

class _TypeOption
    extends StatelessWidget {
  const _TypeOption({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(
      BuildContext context,
      ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius:
        BorderRadius.circular(
          14,
        ),
        child: AnimatedContainer(
          duration:
          const Duration(
            milliseconds: 180,
          ),
          constraints:
          const BoxConstraints(
            minHeight: 82,
          ),
          padding:
          const EdgeInsets
              .symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primary
                .withOpacity(.10)
                : Colors.transparent,
            borderRadius:
            BorderRadius.circular(
              14,
            ),
            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : AppColors.border,
              width:
              selected ? 1.2 : 1,
            ),
          ),
          child: Column(
            mainAxisSize:
            MainAxisSize.min,
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 2,
                overflow:
                TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected
                      ? AppColors.primary
                      : Theme.of(
                    context,
                  )
                      .textTheme
                      .bodyLarge
                      ?.color,
                  fontSize:
                  AppSize.sp(14),
                  fontWeight:
                  FontWeight.w700,
                  height: 1.15,
                ),
              ),

              const SizedBox(
                height: 5,
              ),

              Text(
                subtitle,
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors
                      .textSecondary,
                  fontSize:
                  AppSize.sp(
                    10.5,
                  ),
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================
// Slot Chip
// ======================================================

class _SlotChip
    extends StatelessWidget {
  const _SlotChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(
      BuildContext context,
      ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius:
        BorderRadius.circular(
          20,
        ),
        child: AnimatedContainer(
          duration:
          const Duration(
            milliseconds: 160,
          ),
          padding:
          const EdgeInsets
              .symmetric(
            horizontal: 13,
            vertical: 9,
          ),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primary
                .withOpacity(.14)
                : Theme.of(context)
                .colorScheme
                .surface,
            borderRadius:
            BorderRadius.circular(
              20,
            ),
            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : AppColors.border,
              width:
              selected ? 1.3 : 1,
            ),
          ),
          child: Row(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              if (selected) ...[
                const Icon(
                  Icons.check_rounded,
                  size: 14,
                  color:
                  AppColors.primary,
                ),
                const SizedBox(
                  width: 5,
                ),
              ],
              Text(
                label,
                style: TextStyle(
                  color: selected
                      ? AppColors.primary
                      : Theme.of(
                    context,
                  )
                      .textTheme
                      .bodyMedium
                      ?.color,
                  fontSize:
                  AppSize.sp(11),
                  fontWeight: selected
                      ? FontWeight.w700
                      : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================
// Small Action Button
// ======================================================

class _SmallActionButton
    extends StatelessWidget {
  const _SmallActionButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(
      BuildContext context,
      ) {
    return OutlinedButton(
      onPressed: onPressed,
      style:
      OutlinedButton.styleFrom(
        minimumSize:
        const Size(0, 38),
        padding:
        const EdgeInsets
            .symmetric(
          horizontal: 12,
        ),
        shape:
        RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(
            10,
          ),
        ),
      ),
      child: Text(label),
    );
  }
}

// ======================================================
// Weekday Picker Bottom Sheet
// ======================================================

class _WeekdayPickerSheet
    extends StatelessWidget {
  const _WeekdayPickerSheet({
    required this.selectedValue,
    required this.weekdays,
  });

  final int? selectedValue;
  final List<_WeekdayOption>
  weekdays;

  @override
  Widget build(
      BuildContext context,
      ) {
    return _PickerSheetContainer(
      title: 'Select Weekday',
      subtitle:
      'Choose the day for your weekly availability.',
      child: ListView.separated(
        shrinkWrap: true,
        itemCount:
        weekdays.length,
        separatorBuilder:
            (context, index) =>
        const SizedBox(
          height: 6,
        ),
        itemBuilder:
            (context, index) {
          final day =
          weekdays[index];

          final selected =
              day.value ==
                  selectedValue;

          return _PickerListTile(
            title: day.label,
            icon: Icons
                .calendar_today_rounded,
            selected: selected,
            onTap: () {
              Navigator.pop(
                context,
                day.value,
              );
            },
          );
        },
      ),
    );
  }
}

// ======================================================
// Duration Picker Bottom Sheet
// ======================================================

class _DurationPickerSheet
    extends StatelessWidget {
  const _DurationPickerSheet({
    required this.selectedDuration,
    required this.durations,
  });

  final int selectedDuration;
  final List<int> durations;

  @override
  Widget build(
      BuildContext context,
      ) {
    return _PickerSheetContainer(
      title: 'Slot Duration',
      subtitle:
      'Choose how long each appointment slot should be.',
      child: ListView.separated(
        shrinkWrap: true,
        itemCount:
        durations.length,
        separatorBuilder:
            (context, index) =>
        const SizedBox(
          height: 6,
        ),
        itemBuilder:
            (context, index) {
          final duration =
          durations[index];

          final selected =
              duration ==
                  selectedDuration;

          return _PickerListTile(
            title:
            '$duration minutes',
            icon: Icons.timer_outlined,
            selected: selected,
            onTap: () {
              Navigator.pop(
                context,
                duration,
              );
            },
          );
        },
      ),
    );
  }
}

// ======================================================
// Picker Sheet Container
// ======================================================

class _PickerSheetContainer
    extends StatelessWidget {
  const _PickerSheetContainer({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(
      BuildContext context,
      ) {
    final bottom =
        MediaQuery.of(context)
            .viewInsets
            .bottom;

    return SafeArea(
      child: Padding(
        padding:
        EdgeInsets.only(
          left: 12,
          right: 12,
          bottom: bottom + 12,
        ),
        child: Container(
          constraints:
          const BoxConstraints(
            maxHeight: 520,
          ),
          padding:
          const EdgeInsets.fromLTRB(
            18,
            16,
            18,
            18,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context)
                .colorScheme
                .surface,
            borderRadius:
            BorderRadius.circular(
              24,
            ),
            border: Border.all(
              color: AppColors.border,
            ),
          ),
          child: Column(
            mainAxisSize:
            MainAxisSize.min,
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration:
                  BoxDecoration(
                    color: AppColors
                        .textSecondary
                        .withOpacity(.35),
                    borderRadius:
                    BorderRadius.circular(
                      10,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 18,
              ),

              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(
                  fontWeight:
                  FontWeight.w700,
                ),
              ),

              const SizedBox(
                height: 4,
              ),

              Text(
                subtitle,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(
                  color: AppColors
                      .textSecondary,
                ),
              ),

              const SizedBox(
                height: 16,
              ),

              Flexible(
                child: child,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================
// Picker List Tile
// ======================================================

class _PickerListTile
    extends StatelessWidget {
  const _PickerListTile({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(
      BuildContext context,
      ) {
    return Material(
      color: selected
          ? AppColors.primary
          .withOpacity(.10)
          : Theme.of(context)
          .colorScheme
          .surface,
      borderRadius:
      BorderRadius.circular(
        14,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius:
        BorderRadius.circular(
          14,
        ),
        child: Container(
          height: 54,
          padding:
          const EdgeInsets
              .symmetric(
            horizontal: 14,
          ),
          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.circular(
              14,
            ),
            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : AppColors.border,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration:
                BoxDecoration(
                  color: selected
                      ? AppColors.primary
                      .withOpacity(.12)
                      : AppColors
                      .textSecondary
                      .withOpacity(
                    .08,
                  ),
                  shape:
                  BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 17,
                  color: selected
                      ? AppColors.primary
                      : AppColors
                      .textSecondary,
                ),
              ),

              const SizedBox(
                width: 12,
              ),

              Expanded(
                child: Text(
                  title,
                  style:
                  TextStyle(
                    fontSize:
                    AppSize.sp(
                      14,
                    ),
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ),

              if (selected)
                const Icon(
                  Icons
                      .check_circle_rounded,
                  color:
                  AppColors.primary,
                  size: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================
// Weekday Model
// ======================================================

class _WeekdayOption {
  const _WeekdayOption({
    required this.value,
    required this.label,
  });

  final int value;
  final String label;
}

// ======================================================
// Slot Model
// ======================================================

class _SlotTime {
  const _SlotTime({
    required this.startMinutes,
    required this.endMinutes,
  });

  final int startMinutes;
  final int endMinutes;
}

// ======================================================
// Custom Date Picker
// ======================================================

class _AvailabilityDatePickerDialog
    extends StatefulWidget {
  const _AvailabilityDatePickerDialog({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  State<
      _AvailabilityDatePickerDialog>
  createState() =>
      _AvailabilityDatePickerDialogState();
}

enum _PickerMode {
  day,
  year,
  month,
}

class _AvailabilityDatePickerDialogState
    extends State<
        _AvailabilityDatePickerDialog> {
  late DateTime _selectedDate;

  late int _visibleYear;
  late int _visibleMonth;

  late int _yearPageStart;

  _PickerMode _mode =
      _PickerMode.day;

  static const int _yearsPerPage =
  12;

  static const List<String>
  _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String>
  _weekDays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  @override
  void initState() {
    super.initState();

    _selectedDate =
        widget.initialDate;

    _visibleYear =
        widget.initialDate.year;

    _visibleMonth =
        widget.initialDate.month;

    _yearPageStart =
        (_visibleYear ~/
            _yearsPerPage) *
            _yearsPerPage;
  }

  // ==================================================
  // Helpers
  // ==================================================

  bool _isSameDay(
      DateTime first,
      DateTime second,
      ) {
    return first.year ==
        second.year &&
        first.month ==
            second.month &&
        first.day ==
            second.day;
  }

  bool _isDateAllowed(
      DateTime date,
      ) {
    final normalized =
    DateTime(
      date.year,
      date.month,
      date.day,
    );

    return !normalized
        .isBefore(
      widget.firstDate,
    ) &&
        !normalized.isAfter(
          widget.lastDate,
        );
  }

  bool _isMonthAllowed(
      int year,
      int month,
      ) {
    final firstDay =
    DateTime(year, month, 1);

    final lastDay =
    DateTime(
      year,
      month + 1,
      0,
    );

    return !lastDay.isBefore(
      widget.firstDate,
    ) &&
        !firstDay.isAfter(
          widget.lastDate,
        );
  }

  bool _isYearAllowed(
      int year,
      ) {
    return year >=
        widget.firstDate.year &&
        year <=
            widget.lastDate.year;
  }

  DateTime _safeDate(
      int year,
      int month,
      int day,
      ) {
    final daysInMonth =
        DateTime(
          year,
          month + 1,
          0,
        ).day;

    final safeDay =
    day > daysInMonth
        ? daysInMonth
        : day;

    final result =
    DateTime(
      year,
      month,
      safeDay,
    );

    if (result.isBefore(
      widget.firstDate,
    )) {
      return widget.firstDate;
    }

    if (result.isAfter(
      widget.lastDate,
    )) {
      return widget.lastDate;
    }

    return result;
  }

  // ==================================================
  // Header
  // ==================================================

  Widget _buildHeader() {
    return Column(
      children: [
        Row(
          children: [
            _buildHeaderButton(
              icon:
              Icons.chevron_left_rounded,
              onPressed:
              _previousAction(),
            ),

            const SizedBox(
              width: 12,
            ),

            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius:
                  BorderRadius.circular(
                    10,
                  ),
                  onTap: () {
                    setState(() {
                      _mode =
                          _PickerMode
                              .year;

                      _yearPageStart =
                          (_visibleYear ~/
                              _yearsPerPage) *
                              _yearsPerPage;
                    });
                  },
                  child: Container(
                    height: 46,
                    alignment:
                    Alignment.center,
                    decoration:
                    BoxDecoration(
                      color:
                      _surfaceColor(),
                      borderRadius:
                      BorderRadius
                          .circular(
                        10,
                      ),
                      border: Border.all(
                        color:
                        _borderColor(),
                      ),
                    ),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:
                            _months[
                            _visibleMonth -
                                1],
                            style:
                            TextStyle(
                              color:
                              _textColor(),
                              fontSize: 15,
                              fontWeight:
                              FontWeight
                                  .w700,
                            ),
                          ),
                          const TextSpan(
                            text: '  ',
                          ),
                          TextSpan(
                            text:
                            '$_visibleYear',
                            style:
                            const TextStyle(
                              color:
                              AppColors
                                  .primary,
                              fontSize: 15,
                              fontWeight:
                              FontWeight
                                  .w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(
              width: 12,
            ),

            _buildHeaderButton(
              icon:
              Icons.chevron_right_rounded,
              onPressed:
              _nextAction(),
            ),
          ],
        ),

        const SizedBox(
          height: 14,
        ),

        Text(
          _mode == _PickerMode.year
              ? '$_yearPageStart - '
              '${_yearPageStart + _yearsPerPage - 1}'
              : _mode ==
              _PickerMode.month
              ? '$_visibleYear'
              : '${_months[_visibleMonth - 1]} $_visibleYear',
          style: TextStyle(
            color:
            _secondaryTextColor(),
            fontSize: 13,
            fontWeight:
            FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderButton({
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: 42,
      height: 42,
      child: Material(
        color: _surfaceColor(),
        borderRadius:
        BorderRadius.circular(
          9,
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius:
          BorderRadius.circular(
            9,
          ),
          child: Icon(
            icon,
            size: 22,
            color: onPressed == null
                ? _disabledColor()
                : _secondaryTextColor(),
          ),
        ),
      ),
    );
  }

  // ==================================================
  // Year Picker
  // ==================================================

  Widget _buildYearPicker() {
    return GridView.builder(
      shrinkWrap: true,
      physics:
      const NeverScrollableScrollPhysics(),
      padding:
      const EdgeInsets.only(
        top: 14,
      ),
      itemCount: _yearsPerPage,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.1,
      ),
      itemBuilder:
          (context, index) {
        final year =
            _yearPageStart +
                index;

        final selected =
            year ==
                _selectedDate.year;

        final allowed =
        _isYearAllowed(year);

        return _buildSelectionTile(
          text: '$year',
          selected: selected,
          enabled: allowed,
          onTap: allowed
              ? () {
            setState(() {
              _selectedDate =
                  _safeDate(
                    year,
                    _selectedDate
                        .month,
                    _selectedDate
                        .day,
                  );

              _visibleYear =
                  year;

              _mode =
                  _PickerMode
                      .month;
            });
          }
              : null,
        );
      },
    );
  }

  // ==================================================
  // Month Picker
  // ==================================================

  Widget _buildMonthPicker() {
    return GridView.builder(
      shrinkWrap: true,
      physics:
      const NeverScrollableScrollPhysics(),
      padding:
      const EdgeInsets.only(
        top: 14,
      ),
      itemCount: 12,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.1,
      ),
      itemBuilder:
          (context, index) {
        final month =
            index + 1;

        final selected =
            month ==
                _selectedDate
                    .month &&
                _visibleYear ==
                    _selectedDate
                        .year;

        final allowed =
        _isMonthAllowed(
          _visibleYear,
          month,
        );

        return _buildSelectionTile(
          text: _months[index],
          selected: selected,
          enabled: allowed,
          onTap: allowed
              ? () {
            setState(() {
              _visibleMonth =
                  month;

              _selectedDate =
                  _safeDate(
                    _visibleYear,
                    month,
                    _selectedDate
                        .day,
                  );

              _mode =
                  _PickerMode
                      .day;
            });
          }
              : null,
        );
      },
    );
  }

  // ==================================================
  // Selection Tile
  // ==================================================

  Widget _buildSelectionTile({
    required String text,
    required bool selected,
    required bool enabled,
    required VoidCallback? onTap,
  }) {
    return Material(
      color: selected
          ? AppColors.primary
          : _surfaceColor(),
      borderRadius:
      BorderRadius.circular(
        9,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius:
        BorderRadius.circular(
          9,
        ),
        child: Container(
          alignment:
          Alignment.center,
          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.circular(
              9,
            ),
            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : _borderColor(),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: !enabled
                  ? _disabledColor()
                  : selected
                  ? Colors.white
                  : _textColor(),
              fontSize: 14,
              fontWeight:
              FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  // ==================================================
  // Day Picker
  // ==================================================

  Widget _buildDayPicker() {
    final firstDay =
    DateTime(
      _visibleYear,
      _visibleMonth,
      1,
    );

    final daysInMonth =
        DateTime(
          _visibleYear,
          _visibleMonth + 1,
          0,
        ).day;

    final leadingDays =
        firstDay.weekday - 1;

    final totalCells =
        ((leadingDays +
            daysInMonth) /
            7)
            .ceil() *
            7;

    return Column(
      children: [
        const SizedBox(
          height: 16,
        ),

        Row(
          children:
          _weekDays.map(
                (day) {
              return Expanded(
                child: Center(
                  child: Text(
                    day.substring(
                      0,
                      1,
                    ),
                    style: TextStyle(
                      color:
                      _secondaryTextColor(),
                      fontSize: 12,
                      fontWeight:
                      FontWeight
                          .w700,
                    ),
                  ),
                ),
              );
            },
          ).toList(),
        ),

        const SizedBox(
          height: 8,
        ),

        GridView.builder(
          shrinkWrap: true,
          physics:
          const NeverScrollableScrollPhysics(),
          itemCount: totalCells,
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 5,
            crossAxisSpacing: 5,
            childAspectRatio: 1,
          ),
          itemBuilder:
              (context, index) {
            final dayNumber =
                index -
                    leadingDays +
                    1;

            if (dayNumber < 1 ||
                dayNumber >
                    daysInMonth) {
              return const SizedBox
                  .shrink();
            }

            final date =
            DateTime(
              _visibleYear,
              _visibleMonth,
              dayNumber,
            );

            final enabled =
            _isDateAllowed(
              date,
            );

            final selected =
            _isSameDay(
              date,
              _selectedDate,
            );

            final today =
            _isSameDay(
              date,
              DateTime.now(),
            );

            return Material(
              color: selected
                  ? AppColors.primary
                  : Colors.transparent,
              borderRadius:
              BorderRadius.circular(
                8,
              ),
              child: InkWell(
                onTap: enabled
                    ? () {
                  Navigator.pop(
                    context,
                    date,
                  );
                }
                    : null,
                borderRadius:
                BorderRadius.circular(
                  8,
                ),
                child: Container(
                  alignment:
                  Alignment.center,
                  decoration:
                  BoxDecoration(
                    borderRadius:
                    BorderRadius
                        .circular(
                      8,
                    ),
                    border: Border.all(
                      color: selected
                          ? AppColors
                          .primary
                          : today
                          ? AppColors
                          .primary
                          .withOpacity(
                        .6,
                      )
                          : Colors
                          .transparent,
                    ),
                  ),
                  child: Text(
                    '$dayNumber',
                    style:
                    TextStyle(
                      color: !enabled
                          ? _disabledColor()
                          : selected
                          ? Colors.white
                          : _textColor(),
                      fontSize: 13,
                      fontWeight:
                      selected ||
                          today
                          ? FontWeight
                          .w700
                          : FontWeight
                          .w500,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // ==================================================
  // Navigation
  // ==================================================

  VoidCallback? _previousAction() {
    if (_mode ==
        _PickerMode.year) {
      if (_yearPageStart <=
          widget.firstDate.year) {
        return null;
      }

      return () {
        setState(() {
          _yearPageStart -=
              _yearsPerPage;
        });
      };
    }

    if (_mode ==
        _PickerMode.month) {
      if (_visibleYear <=
          widget.firstDate.year) {
        return null;
      }

      return () {
        setState(() {
          _visibleYear--;

          if (!_isMonthAllowed(
            _visibleYear,
            _visibleMonth,
          )) {
            _visibleMonth = 1;
          }
        });
      };
    }

    final previousMonth =
    DateTime(
      _visibleYear,
      _visibleMonth - 1,
      1,
    );

    final minimumMonth =
    DateTime(
      widget.firstDate.year,
      widget.firstDate.month,
      1,
    );

    if (previousMonth.isBefore(
      minimumMonth,
    )) {
      return null;
    }

    return () {
      setState(() {
        _visibleYear =
            previousMonth.year;

        _visibleMonth =
            previousMonth.month;
      });
    };
  }

  VoidCallback? _nextAction() {
    if (_mode ==
        _PickerMode.year) {
      if (_yearPageStart +
          _yearsPerPage -
          1 >=
          widget.lastDate.year) {
        return null;
      }

      return () {
        setState(() {
          _yearPageStart +=
              _yearsPerPage;
        });
      };
    }

    if (_mode ==
        _PickerMode.month) {
      if (_visibleYear >=
          widget.lastDate.year) {
        return null;
      }

      return () {
        setState(() {
          _visibleYear++;

          if (!_isMonthAllowed(
            _visibleYear,
            _visibleMonth,
          )) {
            _visibleMonth = 12;
          }
        });
      };
    }

    final nextMonth =
    DateTime(
      _visibleYear,
      _visibleMonth + 1,
      1,
    );

    final maximumMonth =
    DateTime(
      widget.lastDate.year,
      widget.lastDate.month,
      1,
    );

    if (nextMonth.isAfter(
      maximumMonth,
    )) {
      return null;
    }

    return () {
      setState(() {
        _visibleYear =
            nextMonth.year;

        _visibleMonth =
            nextMonth.month;
      });
    };
  }

  // ==================================================
  // Colors
  // ==================================================

  Color _surfaceColor() {
    return Theme.of(context)
        .colorScheme
        .surfaceContainerHighest
        .withOpacity(.35);
  }

  Color _borderColor() {
    return Theme.of(context)
        .colorScheme
        .outline
        .withOpacity(.22);
  }

  Color _textColor() {
    return Theme.of(context)
        .colorScheme
        .onSurface;
  }

  Color _secondaryTextColor() {
    return Theme.of(context)
        .colorScheme
        .onSurfaceVariant;
  }

  Color _disabledColor() {
    return Theme.of(context)
        .colorScheme
        .onSurface
        .withOpacity(.25);
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(
      BuildContext context,
      ) {
    return Dialog(
      backgroundColor:
      Colors.transparent,
      insetPadding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 24,
      ),
      child: Container(
        width: double.infinity,
        constraints:
        const BoxConstraints(
          maxWidth: 380,
        ),
        padding:
        const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context)
              .scaffoldBackgroundColor,
          borderRadius:
          BorderRadius.circular(
            14,
          ),
          border: Border.all(
            color: _borderColor(),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black
                  .withOpacity(.35),
              blurRadius: 30,
              offset:
              const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          mainAxisSize:
          MainAxisSize.min,
          children: [
            _buildHeader(),

            AnimatedSwitcher(
              duration:
              const Duration(
                milliseconds: 180,
              ),
              child: KeyedSubtree(
                key: ValueKey(
                  _mode,
                ),
                child: _mode ==
                    _PickerMode.year
                    ? _buildYearPicker()
                    : _mode ==
                    _PickerMode.month
                    ? _buildMonthPicker()
                    : _buildDayPicker(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}