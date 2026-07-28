class ApiConstants {
  ApiConstants._();

  /// Base URL

  static const String baseUrl =
      "https://api.y2worry.com/api";

  /// Authentication

  static const String login =
      "/auth/login";

  static const String logout =
      "/auth/logout";

  static const String profile =
      "/auth/profile";

  /// Appointment

  static const String appointments =
      "/professional/appointments";

  static const String appointmentSlots =
      "/professional/appointment-slots";

  /// Dashboard

  static const String dashboard =
      "/professional/dashboard";

  /// Earnings

  static const String earnings =
      "/professional/earnings";
}