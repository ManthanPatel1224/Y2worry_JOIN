import 'appointment_charge_breakdown_model.dart';
import 'appointment_document_model.dart';
import 'appointment_professional_model.dart';
import 'appointment_status.dart';
import 'appointment_user_model.dart';

class AppointmentModel {
  const AppointmentModel({
    required this.id,
    required this.bookingNumber,
    required this.user,
    required this.bookedByUser,
    required this.professional,
    required this.appointmentDate,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.bookingType,
    required this.bookingFor,
    required this.bookingName,
    required this.bookingPhone,
    required this.bookingAge,
    required this.gender,
    required this.notes,
    required this.requiresCab,
    required this.cabAddress,
    required this.cabLatitude,
    required this.cabLongitude,
    required this.amount,
    required this.totalAmount,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.chargeBreakdown,
    required this.documents,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;

  final String bookingNumber;

  final AppointmentUserModel user;

  final AppointmentUserModel bookedByUser;

  final AppointmentProfessionalModel professional;

  final DateTime? appointmentDate;

  final String startTime;

  final String endTime;

  final AppointmentStatus status;

  final String bookingType;

  final String bookingFor;

  final String bookingName;

  final String bookingPhone;

  final int? bookingAge;

  final String gender;

  final String notes;

  final bool requiresCab;

  final String cabAddress;

  final double? cabLatitude;

  final double? cabLongitude;

  final double amount;

  final double totalAmount;

  final String paymentStatus;

  final String paymentMethod;

  final AppointmentChargeBreakdownModel chargeBreakdown;

  final List<AppointmentDocumentModel> documents;

  final DateTime? createdAt;

  final DateTime? updatedAt;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    double toDouble(dynamic value) {
      if (value == null) return 0;

      if (value is num) {
        return value.toDouble();
      }

      return double.tryParse(value.toString()) ?? 0;
    }

    return AppointmentModel(
      id: json['id'] ?? 0,

      bookingNumber: json['booking_number'] ?? '',

      user: AppointmentUserModel.fromJson(json['user'] ?? {}),

      bookedByUser: AppointmentUserModel.fromJson(json['booked_by_user'] ?? {}),

      professional: AppointmentProfessionalModel.fromJson(
        json['professional'] ?? {},
      ),

      appointmentDate: json['appointment_date'] == null
          ? null
          : DateTime.tryParse(json['appointment_date']),

      startTime: json['start_time'] ?? '',

      endTime: json['end_time'] ?? '',

      status: AppointmentStatusExtension.fromApi(json['status']),

      bookingType: json['booking_type'] ?? '',

      bookingFor: json['booking_for'] ?? '',

      bookingName: json['booking_name'] ?? '',

      bookingPhone: json['booking_phone'] ?? '',

      bookingAge: json['booking_age'],

      gender: (json['user'] as Map<String, dynamic>?)?['gender'] ?? '',

      notes: json['reason'] ?? '',

      requiresCab: json['requires_cab'] ?? false,

      cabAddress: json['cab_address'] ?? '',

      cabLatitude: json['cab_latitude'] == null
          ? null
          : toDouble(json['cab_latitude']),

      cabLongitude: json['cab_longitude'] == null
          ? null
          : toDouble(json['cab_longitude']),

      amount: toDouble(json['amount']),

      totalAmount: toDouble(json['total_amount']),

      paymentStatus: json['payment_status'] ?? '',

      paymentMethod: json['payment_method'] ?? '',

      chargeBreakdown: AppointmentChargeBreakdownModel.fromJson(
        json['charge_breakdown'] ?? {},
      ),

      documents: (json['documents'] as List? ?? [])
          .map(
            (e) => AppointmentDocumentModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),

      createdAt: json['created_at'] == null
          ? null
          : DateTime.tryParse(json['created_at']),

      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.tryParse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_number': bookingNumber,
      'user': user.toJson(),
      'booked_by_user': bookedByUser.toJson(),
      'professional': professional.toJson(),
      'appointment_date': appointmentDate?.toIso8601String(),
      'start_time': startTime,
      'end_time': endTime,
      'status': status.apiValue,
      'booking_type': bookingType,
      'booking_for': bookingFor,
      'booking_name': bookingName,
      'booking_phone': bookingPhone,
      'booking_age': bookingAge,
      'gender': gender,
      'notes': notes,
      'requires_cab': requiresCab,
      'cab_address': cabAddress,
      'cab_latitude': cabLatitude,
      'cab_longitude': cabLongitude,
      'amount': amount,
      'total_amount': totalAmount,
      'payment_status': paymentStatus,
      'payment_method': paymentMethod,
      'charge_breakdown': chargeBreakdown.toJson(),
      'documents': documents.map((e) => e.toJson()).toList(),
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
