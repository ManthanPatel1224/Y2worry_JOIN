class AppointmentChargeBreakdownModel {
  const AppointmentChargeBreakdownModel({
    required this.consultationFee,
    required this.cabAmount,
    required this.platformFeePercentage,
    required this.platformFeeAmount,
    required this.gstPercentage,
    required this.gstAmount,
    required this.totalAmount,
  });

  final double consultationFee;

  final double cabAmount;

  final double platformFeePercentage;

  final double platformFeeAmount;

  final double gstPercentage;

  final double gstAmount;

  final double totalAmount;

  factory AppointmentChargeBreakdownModel.fromJson(
      Map<String, dynamic> json,
      ) {
    double toDouble(dynamic value) {
      if (value == null) return 0;

      if (value is num) {
        return value.toDouble();
      }

      return double.tryParse(value.toString()) ?? 0;
    }

    return AppointmentChargeBreakdownModel(
      consultationFee: toDouble(
        json['consultation_fee'],
      ),

      cabAmount: toDouble(
        json['cab_amount'],
      ),

      platformFeePercentage: toDouble(
        json['platform_fee_percentage'],
      ),

      platformFeeAmount: toDouble(
        json['platform_fee_amount'],
      ),

      gstPercentage: toDouble(
        json['gst_percentage'],
      ),

      gstAmount: toDouble(
        json['gst_amount'],
      ),

      totalAmount: toDouble(
        json['total_amount'],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'consultation_fee': consultationFee,
      'cab_amount': cabAmount,
      'platform_fee_percentage': platformFeePercentage,
      'platform_fee_amount': platformFeeAmount,
      'gst_percentage': gstPercentage,
      'gst_amount': gstAmount,
      'total_amount': totalAmount,
    };
  }
}