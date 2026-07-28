class AppointmentModel {
  final int id;
  final String patientName;
  final String date;
  final String time;
  final String amount;
  final String status;
  final String type;
  final bool emergency;

  AppointmentModel({
    required this.id,
    required this.patientName,
    required this.date,
    required this.time,
    required this.amount,
    required this.status,
    required this.type,
    this.emergency = false,
  });
}