class ApiEndpoints {
  ApiEndpoints._();

  // Authentication
  static const login = '/auth/login';
  static const logout = '/auth/logout';
  static const profile = '/auth/profile';

  // Dashboard
  static const dashboard = '/professional/dashboard';

  // Appointment
  static const appointments = '/professional/appointments';
  static const appointmentSlots = '/professional/appointment-slots';

  // Earnings
  static const earnings = '/professional/earnings';
}