import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_size.dart';
import '../widgets/availability_form.dart';
import '../widgets/custom_date_slots_section.dart';
import '../widgets/regular_slots_section.dart';
import '../widgets/slot_statistics.dart';
import '../widgets/weekly_slots_section.dart';

class SlotsScreen extends StatefulWidget {
  const SlotsScreen({
    super.key,
    this.initiallyShowCreate = false,
  });

  /// True when the user comes from:
  ///
  /// Appointment -> Create Slot
  ///
  /// False when the user comes from:
  ///
  /// Appointment -> Manage
  final bool initiallyShowCreate;

  @override
  State<SlotsScreen> createState() => _SlotsScreenState();
}

class _SlotsScreenState extends State<SlotsScreen> {
  // ==================================================
  // State
  // ==================================================

  late bool _showCreateAvailability;

  // ==================================================
  // Lifecycle
  // ==================================================

  @override
  void initState() {
    super.initState();

    _showCreateAvailability = widget.initiallyShowCreate;
  }

  // ==================================================
  // Create Availability
  // ==================================================

  void _openCreateAvailability() {
    setState(() {
      _showCreateAvailability = true;
    });
  }

  void _closeCreateAvailability() {
    setState(() {
      _showCreateAvailability = false;
    });
  }

  // ==================================================
  // AppBar
  // ==================================================

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final theme = Theme.of(context);

    return PreferredSize(
      preferredSize: Size.fromHeight(AppSize.h(76)),
      child: AppBar(
        automaticallyImplyLeading: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,

        // Keep the title vertically centered inside
        // the larger AppBar.
        centerTitle: false,
        titleSpacing: 0,

        title: Row(
          children: [
            // --------------------------------------------------
            // Page Icon
            // --------------------------------------------------
            Container(
              width: AppSize.w(44),
              height: AppSize.w(44),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.08),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.event_available_rounded,
                color: AppColors.primary,
                size: 23,
              ),
            ),

            SizedBox(width: AppSize.w(12)),

            // --------------------------------------------------
            // Title + Mode
            // --------------------------------------------------
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Slots',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  SizedBox(height: AppSize.h(2)),

                  Text(
                    _showCreateAvailability
                        ? 'Add availability'
                        : 'Manage availability',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        // --------------------------------------------------
        // Action
        // --------------------------------------------------
        actions: [
          Padding(
            padding: EdgeInsets.only(
              right: AppSize.w(10),
            ),
            child: _showCreateAvailability
                ? _AppBarAction(
              icon: Icons.close_rounded,
              tooltip: 'Close',
              onTap: _closeCreateAvailability,
            )
                : _AppBarAction(
              icon: Icons.add_rounded,
              tooltip: 'Add Slot',
              onTap: _openCreateAvailability,
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme = Theme.of(context);

    return Scaffold(
      appBar: _buildAppBar(context),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.only(
              left: AppSpacing.screenPadding,
              right: AppSpacing.screenPadding,
              top: AppSize.h(4),
              bottom: AppSize.h(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ==================================================
                // Body Introduction
                // ==================================================
                Text(
                  'Manage your availability with ease',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: AppSize.h(5)),

                Text(
                  'Create and organize your consultation slots '
                      'for regular, weekly, or specific dates.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.45,
                  ),
                ),

                SizedBox(height: AppSize.h(20)),

                // ==================================================
                // Add Availability
                // ==================================================
                if (_showCreateAvailability) ...[
                  AvailabilityForm(
                    onClose: _closeCreateAvailability,
                  ),

                  SizedBox(height: AppSize.h(22)),
                ],

                // ==================================================
                // Slot Statistics
                // ==================================================
                const SlotStatistics(),

                SizedBox(height: AppSize.h(22)),

                // ==================================================
                // Regular Slots
                // ==================================================
                const RegularSlotsSection(),

                SizedBox(height: AppSize.h(22)),

                // ==================================================
                // Weekly Slots
                // ==================================================
                const WeeklySlotsSection(),

                SizedBox(height: AppSize.h(22)),

                // ==================================================
                // Custom Date Slots
                // ==================================================
                const CustomDateSlotsSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==================================================
// AppBar Action
// ==================================================

class _AppBarAction extends StatelessWidget {
  const _AppBarAction({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary.withOpacity(.08),
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: AppSize.w(44),
            height: AppSize.w(44),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 23,
            ),
          ),
        ),
      ),
    );
  }
}