class ApiConstants {
  ApiConstants._();

  /// ==================================================
  /// Base URL
  /// ==================================================

  static const String baseUrl = "https://stg.y2worry.com/api";

  /// ==================================================
  /// AUTH
  /// ==================================================

  static const String login = "/auth/login";

  /// ==================================================
  /// DASHBOARD
  /// ==================================================

  static const String dashboard = "/professional/dashboard";

  /// ==================================================
  /// APPOINTMENTS
  /// ==================================================

  /// GET /appointments
  static const String appointments = "/appointments";

  /// ==================================================
  /// AVAILABILITIES
  /// ==================================================
  static const String availabilities = "/availabilities";

  /// ==================================================
  /// CATEGORIES
  /// ==================================================

  /// GET /categories
  static const String categories = "/categories";

  /// POST /appointments/{appointmentId}/{action}
  static const String appointmentAction = "/appointments";

  static const String appointmentDetails = "/professional/appointments/";

  static const String updateAppointmentStatus =
      "/professional/appointments/status";

  /// ==================================================
  /// CHAT
  /// ==================================================

  /// GET /chat/conversations
  static const String chatConversations = "/chat/conversations";

  /// GET /chat/unread-count
  static const String unreadChatCount = "/chat/unread-count";

  /// GET /chat/conversations/{conversationId}/messages
  static String chatMessages(int conversationId) =>
      "/chat/conversations/$conversationId/messages";

  /// POST /chat/conversations/{conversationId}/messages
  static String sendChatMessage(int conversationId) =>
      "/chat/conversations/$conversationId/messages";

  /// POST /chat/conversations/{conversationId}/seen
  static String markChatSeen(int conversationId) =>
      "/chat/conversations/$conversationId/seen";
}
