import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../widgets/custom_text_field.dart';

class DatePickerField extends StatelessWidget {
  const DatePickerField({
    super.key,
    required this.controller,
    this.title,
    this.hintText,
    this.errorText,
    this.isRequired = false,
    this.firstDate,
    this.lastDate,
    this.initialDate,
    this.focusNode,
    this.onChanged,
  });

  // ==================================================
  // Controller
  // ==================================================

  final TextEditingController controller;

  // ==================================================
  // Focus
  // ==================================================

  final FocusNode? focusNode;

  // ==================================================
  // Field Configuration
  // ==================================================

  final String? title;
  final String? hintText;
  final String? errorText;
  final bool isRequired;

  // ==================================================
  // Date Configuration
  // ==================================================

  final DateTime? firstDate;
  final DateTime? lastDate;
  final DateTime? initialDate;

  // ==================================================
  // Callback
  // ==================================================

  final ValueChanged<DateTime>? onChanged;

  // ==================================================
  // Open Date Picker
  // ==================================================

  Future<void> _selectDate(BuildContext context) async {
    FocusScope.of(context).unfocus();

    final now = DateTime.now();

    final minimumDate = _dateOnly(firstDate ?? DateTime(1950, 1, 1));

    final maximumDate = _dateOnly(lastDate ?? now);

    DateTime selectedDate = _dateOnly(
      initialDate ?? DateTime(now.year - 25, now.month, now.day),
    );

    // --------------------------------------------------
    // Keep Initial Date Inside Allowed Range
    // --------------------------------------------------

    if (selectedDate.isBefore(minimumDate)) {
      selectedDate = minimumDate;
    }

    if (selectedDate.isAfter(maximumDate)) {
      selectedDate = maximumDate;
    }

    // --------------------------------------------------
    // Show Custom Picker
    // --------------------------------------------------

    final pickedDate = await showDialog<DateTime>(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return _DatePickerDialog(
          initialDate: selectedDate,
          firstDate: minimumDate,
          lastDate: maximumDate,
        );
      },
    );

    if (pickedDate == null) {
      return;
    }

    // --------------------------------------------------
    // Backend Format
    // --------------------------------------------------

    controller.text = DateFormat('yyyy-MM-dd').format(pickedDate);

    onChanged?.call(pickedDate);
  }

  // ==================================================
  // Date Only
  // ==================================================

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,

      // --------------------------------------------------
      // Focus
      // --------------------------------------------------
      focusNode: focusNode,

      // --------------------------------------------------
      // Field
      // --------------------------------------------------
      title: title,
      hintText: hintText ?? 'Select Date',
      errorText: errorText,
      isRequired: isRequired,

      // --------------------------------------------------
      // Read Only
      // --------------------------------------------------
      readOnly: true,

      // --------------------------------------------------
      // Calendar Icon
      // --------------------------------------------------
      suffixIcon: const Icon(
        Icons.calendar_month_rounded,
        color: AppColors.primary,
      ),

      // --------------------------------------------------
      // Open Calendar
      // --------------------------------------------------
      onTap: () => _selectDate(context),
    );
  }
}

// ======================================================
// Custom Date Picker Dialog
// ======================================================

class _DatePickerDialog extends StatefulWidget {
  const _DatePickerDialog({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  State<_DatePickerDialog> createState() => _DatePickerDialogState();
}

enum _PickerMode { day, year, month }

class _DatePickerDialogState extends State<_DatePickerDialog> {
  // ==================================================
  // State
  // ==================================================

  late DateTime _selectedDate;

  late int _visibleYear;
  late int _visibleMonth;

  late int _yearPageStart;

  _PickerMode _mode = _PickerMode.day;

  // ==================================================
  // Constants
  // ==================================================

  static const int _yearsPerPage = 12;

  static const List<String> _months = [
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

  static const List<String> _weekDays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  // ==================================================
  // Init
  // ==================================================

  @override
  void initState() {
    super.initState();

    _selectedDate = widget.initialDate;

    _visibleYear = widget.initialDate.year;
    _visibleMonth = widget.initialDate.month;

    _yearPageStart = (_visibleYear ~/ _yearsPerPage) * _yearsPerPage;
  }

  // ==================================================
  // Helpers
  // ==================================================

  bool _isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  bool _isDateAllowed(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);

    return !normalized.isBefore(widget.firstDate) &&
        !normalized.isAfter(widget.lastDate);
  }

  bool _isMonthAllowed(int year, int month) {
    final firstDay = DateTime(year, month, 1);

    final lastDay = DateTime(year, month + 1, 0);

    return !lastDay.isBefore(widget.firstDate) &&
        !firstDay.isAfter(widget.lastDate);
  }

  bool _isYearAllowed(int year) {
    return year >= widget.firstDate.year && year <= widget.lastDate.year;
  }

  // ==================================================
  // Header
  // ==================================================

  Widget _buildHeader() {
    return Column(
      children: [
        Row(
          children: [
            // ------------------------------------------------
            // Previous
            // ------------------------------------------------
            _buildHeaderButton(
              icon: Icons.chevron_left_rounded,
              onPressed: _canMovePrevious(),
            ),

            const SizedBox(width: 12),

            // ------------------------------------------------
            // Month + Year Selector
            // ------------------------------------------------
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () {
                    setState(() {
                      _mode = _PickerMode.year;

                      _yearPageStart =
                          (_visibleYear ~/ _yearsPerPage) * _yearsPerPage;
                    });
                  },
                  child: Container(
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _surfaceColor(),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: _borderColor()),
                    ),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: _months[_visibleMonth - 1],
                            style: TextStyle(
                              color: _textColor(),
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const TextSpan(text: '  '),
                          TextSpan(
                            text: '$_visibleYear',
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // ------------------------------------------------
            // Next
            // ------------------------------------------------
            _buildHeaderButton(
              icon: Icons.chevron_right_rounded,
              onPressed: _canMoveNext(),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // --------------------------------------------------
        // Mode Information
        // --------------------------------------------------
        Text(
          _mode == _PickerMode.year
              ? _yearRangeText()
              : _mode == _PickerMode.month
              ? '$_visibleYear'
              : '${_months[_visibleMonth - 1]} $_visibleYear',
          style: TextStyle(
            color: _secondaryTextColor(),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ==================================================
  // Header Button
  // ==================================================

  Widget _buildHeaderButton({
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: 42,
      height: 42,
      child: Material(
        color: _surfaceColor(),
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(9),
          child: Icon(
            icon,
            size: 22,
            color: onPressed == null ? _disabledColor() : _secondaryTextColor(),
          ),
        ),
      ),
    );
  }

  // ==================================================
  // Year Range
  // ==================================================

  String _yearRangeText() {
    final start = _yearPageStart;

    final end = _yearPageStart + _yearsPerPage - 1;

    return '$start - $end';
  }

  // ==================================================
  // Year Picker
  // ==================================================

  Widget _buildYearPicker() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 14),
      itemCount: _yearsPerPage,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.1,
      ),
      itemBuilder: (context, index) {
        final year = _yearPageStart + index;

        final bool isSelected = year == _selectedDate.year;

        final bool isAllowed = _isYearAllowed(year);

        return _buildSelectionTile(
          text: '$year',
          selected: isSelected,
          enabled: isAllowed,
          onTap: isAllowed
              ? () {
                  setState(() {
                    _selectedDate = _safeDate(
                      year,
                      _selectedDate.month,
                      _selectedDate.day,
                    );

                    _visibleYear = year;

                    _mode = _PickerMode.month;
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
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 14),
      itemCount: 12,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.1,
      ),
      itemBuilder: (context, index) {
        final month = index + 1;

        final bool isSelected =
            month == _selectedDate.month && _visibleYear == _selectedDate.year;

        final bool isAllowed = _isMonthAllowed(_visibleYear, month);

        return _buildSelectionTile(
          text: _months[index],
          selected: isSelected,
          enabled: isAllowed,
          onTap: isAllowed
              ? () {
                  setState(() {
                    _visibleMonth = month;

                    _selectedDate = _safeDate(
                      _visibleYear,
                      month,
                      _selectedDate.day,
                    );

                    _mode = _PickerMode.day;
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
      color: selected ? AppColors.primary : _surfaceColor(),
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected ? AppColors.primary : _borderColor(),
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
              fontWeight: FontWeight.w700,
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
    final firstDay = DateTime(_visibleYear, _visibleMonth, 1);

    final daysInMonth = DateTime(_visibleYear, _visibleMonth + 1, 0).day;

    // Monday = 1 ... Sunday = 7
    final leadingDays = firstDay.weekday - 1;

    final totalCells = ((leadingDays + daysInMonth) / 7).ceil() * 7;

    return Column(
      children: [
        const SizedBox(height: 16),

        // ------------------------------------------------
        // Week Days
        // ------------------------------------------------
        Row(
          children: _weekDays.map((day) {
            return Expanded(
              child: Center(
                child: Text(
                  day.substring(0, 1),
                  style: TextStyle(
                    color: _secondaryTextColor(),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 8),

        // ------------------------------------------------
        // Calendar
        // ------------------------------------------------
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: totalCells,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 5,
            crossAxisSpacing: 5,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final dayNumber = index - leadingDays + 1;

            if (dayNumber < 1 || dayNumber > daysInMonth) {
              return const SizedBox.shrink();
            }

            final date = DateTime(_visibleYear, _visibleMonth, dayNumber);

            final bool enabled = _isDateAllowed(date);

            final bool selected = _isSameDay(date, _selectedDate);

            final bool today = _isSameDay(date, DateTime.now());

            return Material(
              color: selected ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              child: InkWell(
                onTap: enabled
                    ? () {
                        Navigator.pop(context, date);
                      }
                    : null,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: selected
                          ? AppColors.primary
                          : today
                          ? AppColors.primary.withOpacity(.6)
                          : Colors.transparent,
                    ),
                  ),
                  child: Text(
                    '$dayNumber',
                    style: TextStyle(
                      color: !enabled
                          ? _disabledColor()
                          : selected
                          ? Colors.white
                          : _textColor(),
                      fontSize: 13,
                      fontWeight: selected || today
                          ? FontWeight.w700
                          : FontWeight.w500,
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
  // Safe Date
  // ==================================================

  DateTime _safeDate(int year, int month, int day) {
    final daysInMonth = DateTime(year, month + 1, 0).day;

    final safeDay = day > daysInMonth ? daysInMonth : day;

    final result = DateTime(year, month, safeDay);

    if (result.isBefore(widget.firstDate)) {
      return widget.firstDate;
    }

    if (result.isAfter(widget.lastDate)) {
      return widget.lastDate;
    }

    return result;
  }

  // ==================================================
  // Navigation
  // ==================================================

  VoidCallback? _canMovePrevious() {
    if (_mode == _PickerMode.year) {
      if (_yearPageStart <= widget.firstDate.year) {
        return null;
      }

      return () {
        setState(() {
          _yearPageStart -= _yearsPerPage;
        });
      };
    }

    if (_mode == _PickerMode.month) {
      if (_visibleYear <= widget.firstDate.year) {
        return null;
      }

      return () {
        setState(() {
          _visibleYear--;

          if (!_isMonthAllowed(_visibleYear, _visibleMonth)) {
            _visibleMonth = 1;
          }
        });
      };
    }

    // --------------------------------------------------
    // Day Mode
    // --------------------------------------------------

    final previousMonth = DateTime(_visibleYear, _visibleMonth - 1, 1);

    if (previousMonth.year < widget.firstDate.year) {
      return null;
    }

    return () {
      setState(() {
        _visibleYear = previousMonth.year;

        _visibleMonth = previousMonth.month;
      });
    };
  }

  VoidCallback? _canMoveNext() {
    if (_mode == _PickerMode.year) {
      if (_yearPageStart + _yearsPerPage - 1 >= widget.lastDate.year) {
        return null;
      }

      return () {
        setState(() {
          _yearPageStart += _yearsPerPage;
        });
      };
    }

    if (_mode == _PickerMode.month) {
      if (_visibleYear >= widget.lastDate.year) {
        return null;
      }

      return () {
        setState(() {
          _visibleYear++;

          if (!_isMonthAllowed(_visibleYear, _visibleMonth)) {
            _visibleMonth = 12;
          }
        });
      };
    }

    // --------------------------------------------------
    // Day Mode
    // --------------------------------------------------

    final nextMonth = DateTime(_visibleYear, _visibleMonth + 1, 1);

    if (nextMonth.year > widget.lastDate.year) {
      return null;
    }

    return () {
      setState(() {
        _visibleYear = nextMonth.year;

        _visibleMonth = nextMonth.month;
      });
    };
  }

  // ==================================================
  // Colors
  // ==================================================

  Color _surfaceColor() {
    return Theme.of(
      context,
    ).colorScheme.surfaceContainerHighest.withOpacity(.35);
  }

  Color _borderColor() {
    return Theme.of(context).colorScheme.outline.withOpacity(.22);
  }

  Color _textColor() {
    return Theme.of(context).colorScheme.onSurface;
  }

  Color _secondaryTextColor() {
    return Theme.of(context).colorScheme.onSurfaceVariant;
  }

  Color _disabledColor() {
    return Theme.of(context).colorScheme.onSurface.withOpacity(.25);
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 380),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _borderColor()),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.35),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ------------------------------------------------
            // Header
            // ------------------------------------------------
            _buildHeader(),

            // ------------------------------------------------
            // Content
            // ------------------------------------------------
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              child: KeyedSubtree(
                key: ValueKey(_mode),
                child: _mode == _PickerMode.year
                    ? _buildYearPicker()
                    : _mode == _PickerMode.month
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
