class ApiConstants {
  ApiConstants._();

  /// Base URL
  static const String baseUrl = "https://api.y2worry.com/api";

  /// ==========================
  /// AUTH
  /// ==========================

  static const String login = "/auth/login";

  /// ==========================
  /// DASHBOARD
  /// ==========================

  static const String dashboard =
      "/professional/dashboard";

  /// ==========================
  /// APPOINTMENTS
  /// ==========================

  static const String appointments = "/professional/appointments";

  static const String appointmentDetails =
      "/professional/appointments/";

  static const String updateAppointmentStatus =
      "/professional/appointments/status";
}