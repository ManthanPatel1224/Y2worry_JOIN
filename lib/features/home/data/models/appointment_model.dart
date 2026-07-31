class AppointmentModel {
  const AppointmentModel({
    required this.patientName,
    required this.dateTime,
    required this.amount,
    required this.status,
    this.isEmergency = false,
  });

  final String patientName;
  final String dateTime;
  final String amount;
  final String status;
  final bool isEmergency;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      patientName: json['patient_name'] ?? '',
      dateTime: json['date_time'] ?? '',
      amount: json['amount']?.toString() ?? '',
      status: json['status'] ?? '',
      isEmergency: json['is_emergency'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'patient_name': patientName,
      'date_time': dateTime,
      'amount': amount,
      'status': status,
      'is_emergency': isEmergency,
    };
  }
}
