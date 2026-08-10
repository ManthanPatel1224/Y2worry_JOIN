import 'package:flutter/material.dart';

import '../../../../../core/app/dialogs/app_loading_dialog.dart';
import '../../../../../core/services/document_service.dart';
import '../../../../../core/utils/app_size.dart';
import '../../../../../core/utils/appointment_date_formatter.dart';
import '../../../../../widgets/app_message.dart';
import '../../../data/models/appointment_action.dart';
import '../../../data/models/appointment_action_type.dart';
import '../../../data/models/appointment_model.dart';
import '../appointment_card/appointment_status_chip.dart';
import 'appointment_detail_section.dart';
import 'document_card.dart';

class AppointmentDetailsBottomSheet extends StatelessWidget {
  const AppointmentDetailsBottomSheet({
    super.key,
    required this.appointment,
    required this.actions,
    required this.onAction,
  });

  final AppointmentModel appointment;

  final List<AppointmentAction> actions;

  final ValueChanged<AppointmentActionType> onAction;

  static Future<void> show(
    BuildContext context, {
    required AppointmentModel appointment,
    required List<AppointmentAction> actions,
    required ValueChanged<AppointmentActionType> onAction,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return AppointmentDetailsBottomSheet(
          appointment: appointment,
          actions: actions,
          onAction: onAction,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .90,
      minChildSize: .60,
      maxChildSize: .95,
      builder: (context, controller) {
        return Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),

              Container(
                width: 56,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(50),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  controller: controller,
                  padding: EdgeInsets.all(AppSize.w(20)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Header(appointment: appointment),

                      SizedBox(height: AppSize.h(24)),

                      AppointmentDetailSection(
                        title: "Appointment Information",
                        icon: Icons.calendar_month_rounded,
                        children: [
                          _InfoTile(
                            icon: Icons.confirmation_number_outlined,
                            title: "Booking ID",
                            value: appointment.bookingNumber,
                          ),

                          _InfoTile(
                            icon: Icons.calendar_today_rounded,
                            title: "Appointment Date",
                            value: AppointmentDateFormatter.appointmentDate(
                              appointment,
                            ),
                          ),

                          _InfoTile(
                            icon: Icons.access_time_rounded,
                            title: "Appointment Time",
                            value: AppointmentDateFormatter.appointmentTime(
                              appointment,
                            ),
                          ),

                          _InfoTile(
                            icon: Icons.category_outlined,
                            title: "Booking Type",
                            value: appointment.bookingType,
                          ),

                          _InfoTile(
                            icon: Icons.person_outline_rounded,
                            title: "Booking For",
                            value: appointment.bookingFor,
                          ),
                        ],
                      ),

                      AppointmentDetailSection(
                        title: "Patient Information",
                        icon: Icons.person_outline_rounded,
                        children: [
                          _InfoTile(
                            icon: Icons.phone_outlined,
                            title: "Phone Number",
                            value: appointment.bookingPhone,
                          ),

                          if (appointment.bookingAge != null)
                            _InfoTile(
                              icon: Icons.cake_outlined,
                              title: "Age",
                              value: "${appointment.bookingAge} Years",
                            ),

                          _InfoTile(
                            icon: Icons.badge_outlined,
                            title: "Gender",
                            value: appointment.gender,
                          ),
                        ],
                      ),

                      AppointmentDetailSection(
                        title: "Payment Information",
                        icon: Icons.payments_outlined,
                        children: [
                          _PaymentRow(
                            title: "Consultation Fee",
                            value: _currency(
                              appointment.chargeBreakdown.consultationFee,
                            ),
                          ),

                          if (appointment.chargeBreakdown.platformFeeAmount > 0)
                            _PaymentRow(
                              title:
                                  "Platform Fee (${appointment.chargeBreakdown.platformFeePercentage.toStringAsFixed(0)}%)",
                              value: _currency(
                                appointment.chargeBreakdown.platformFeeAmount,
                              ),
                            ),

                          if (appointment.chargeBreakdown.gstAmount > 0)
                            _PaymentRow(
                              title:
                                  "GST (${appointment.chargeBreakdown.gstPercentage.toStringAsFixed(0)}%)",
                              value: _currency(
                                appointment.chargeBreakdown.gstAmount,
                              ),
                            ),

                          if (appointment.chargeBreakdown.cabAmount > 0)
                            _PaymentRow(
                              title: "Cab Charges",
                              value: _currency(
                                appointment.chargeBreakdown.cabAmount,
                              ),
                            ),

                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Divider(
                              color: Theme.of(context).dividerColor,
                            ),
                          ),

                          _PaymentRow(
                            title: "Total Amount",
                            value: _currency(
                              appointment.chargeBreakdown.totalAmount,
                            ),
                            isTotal: true,
                            valueColor: Colors.green,
                          ),

                          const SizedBox(height: 12),

                          _PaymentRow(
                            title: "Payment Method",
                            value: appointment.paymentMethod,
                          ),

                          _PaymentRow(
                            title: "Payment Status",
                            value: appointment.paymentStatus,
                            valueColor:
                                appointment.paymentStatus.toLowerCase() ==
                                    "paid"
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ],
                      ),

                      if (appointment.notes.trim().isNotEmpty)
                        AppointmentDetailSection(
                          title: "Notes",
                          icon: Icons.sticky_note_2_outlined,
                          children: [
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(AppSize.w(16)),
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest
                                    .withOpacity(.35),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: Theme.of(
                                    context,
                                  ).dividerColor.withOpacity(.4),
                                ),
                              ),
                              child: Text(
                                appointment.notes,
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyMedium?.copyWith(height: 1.5),
                              ),
                            ),
                          ],
                        ),

                      if (appointment.requiresCab)
                        AppointmentDetailSection(
                          title: "Cab Details",
                          icon: Icons.local_taxi_outlined,
                          children: [
                            _InfoTile(
                              icon: Icons.location_on_outlined,
                              title: "Pickup Address",
                              value: appointment.cabAddress,
                            ),

                            if (appointment.cabLatitude != null &&
                                appointment.cabLongitude != null)
                              _InfoTile(
                                icon: Icons.pin_drop_outlined,
                                title: "Location",
                                value:
                                    "${appointment.cabLatitude}, ${appointment.cabLongitude}",
                              ),
                          ],
                        ),

                      if (appointment.documents.isNotEmpty)
                        AppointmentDetailSection(
                          title: "Documents",
                          icon: Icons.folder_outlined,
                          children: appointment.documents.map((document) {
                            return DocumentCard(
                              document: document,

                              onPreview: () async {
                                AppLoadingDialog.show(
                                  context,
                                  message: "Opening document...",
                                );

                                final result = await DocumentService.preview(
                                  document,
                                );

                                if (!context.mounted) return;

                                AppLoadingDialog.hide(context);

                                if (!result.success) {
                                  AppMessage.error(
                                    context,
                                    result.message ??
                                        "Unable to open document.",
                                  );
                                }
                              },

                              onDownload: () async {
                                AppLoadingDialog.show(
                                  context,
                                  message: "Downloading document...",
                                );

                                final result = await DocumentService.download(
                                  document,
                                );

                                if (!context.mounted) return;

                                AppLoadingDialog.hide(context);

                                if (!result.success) {
                                  AppMessage.error(
                                    context,
                                    result.message ??
                                        "Unable to download document.",
                                  );
                                }
                              },
                            );
                          }).toList(),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Helpers

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer.withOpacity(.35),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: theme.colorScheme.primary),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value.isEmpty ? "-" : value,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final initials = _initials(appointment.bookingName);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: AppSize.w(30),
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Text(
            initials,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
        ),

        SizedBox(width: AppSize.w(16)),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appointment.bookingName,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: AppSize.h(4)),

              Text(
                "Booking ID • ${appointment.bookingNumber}",
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),

              SizedBox(height: AppSize.h(10)),

              AppointmentStatusChip(status: appointment.status),
            ],
          ),
        ),
      ],
    );
  }

  String _initials(String name) {
    if (name.trim().isEmpty) {
      return "?";
    }

    final parts = name.trim().split(" ");

    if (parts.length == 1) {
      return parts.first[0].toUpperCase();
    }

    return "${parts.first[0]}${parts.last[0]}".toUpperCase();
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({
    required this.title,
    required this.value,
    this.isTotal = false,
    this.valueColor,
  });

  final String title;
  final String value;
  final bool isTotal;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final titleStyle = isTotal
        ? theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
        : theme.textTheme.bodyMedium;

    final valueStyle = isTotal
        ? theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: valueColor ?? theme.colorScheme.primary,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: valueColor,
          );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Text(title, style: titleStyle)),

          Text(value, style: valueStyle),
        ],
      ),
    );
  }
}

String _currency(double amount) {
  return "₹${amount.toStringAsFixed(2)}";
}
