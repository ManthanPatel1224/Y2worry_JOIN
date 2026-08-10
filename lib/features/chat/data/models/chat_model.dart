import 'chat_participet_model.dart';
import 'last_message_model.dart';

class ChatModel {
  final int id;

  final String type;

  final int appointmentId;

  final int? tripId;

  final int unreadCount;

  final bool isActive;

  final String? closedAt;

  final List<ChatParticipantModel> participants;

  final LastMessageModel? lastMessage;

  final DateTime? createdAt;

  final DateTime? updatedAt;

  const ChatModel({
    required this.id,
    required this.type,
    required this.appointmentId,
    required this.tripId,
    required this.unreadCount,
    required this.isActive,
    required this.closedAt,
    required this.participants,
    required this.lastMessage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json["id"] ?? 0,

      type: json["type"] ?? "",

      appointmentId: json["appointment_id"] ?? 0,

      tripId: json["trip_id"],

      unreadCount: json["unread_count"] ?? 0,

      isActive: json["is_active"] ?? false,

      closedAt: json["closed_at"],

      participants: (json["participants"] as List? ?? [])
          .map((e) => ChatParticipantModel.fromJson(e))
          .toList(),

      lastMessage: json["last_message"] == null
          ? null
          : LastMessageModel.fromJson(json["last_message"]),

      createdAt: json["created_at"] == null
          ? null
          : DateTime.tryParse(json["created_at"]),

      updatedAt: json["updated_at"] == null
          ? null
          : DateTime.tryParse(json["updated_at"]),
    );
  }

  ChatModel copyWith({
    int? id,
    String? type,
    int? appointmentId,
    int? tripId,
    int? unreadCount,
    bool? isActive,
    String? closedAt,
    List<ChatParticipantModel>? participants,
    LastMessageModel? lastMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ChatModel(
      id: id ?? this.id,
      type: type ?? this.type,
      appointmentId: appointmentId ?? this.appointmentId,
      tripId: tripId ?? this.tripId,
      unreadCount: unreadCount ?? this.unreadCount,
      isActive: isActive ?? this.isActive,
      closedAt: closedAt ?? this.closedAt,
      participants: participants ?? this.participants,
      lastMessage: lastMessage ?? this.lastMessage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  ChatParticipantModel? get professional {
    try {
      return participants.firstWhere((e) => e.role == "professional");
    } catch (_) {
      return null;
    }
  }

  ChatParticipantModel? get user {
    try {
      return participants.firstWhere((e) => e.role == "user");
    } catch (_) {
      return null;
    }
  }

  /// Always returns the participant that should be displayed.
  ChatParticipantModel? get displayParticipant {
    if (user != null) {
      return user;
    }

    if (professional != null) {
      return professional;
    }

    if (participants.isNotEmpty) {
      return participants.first;
    }

    return null;
  }

  String get previewText {
    if (lastMessage == null) {
      return "Start your conversation";
    }

    if (lastMessage!.isImage) {
      return "📷 Photo";
    }

    if (lastMessage!.isFile) {
      return "📎 Attachment";
    }

    return lastMessage!.message;
  }
}
