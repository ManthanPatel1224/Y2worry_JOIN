import 'chat_sender_model.dart';

class ChatMessageModel {
  final int id;

  final int conversationId;

  final int senderId;

  final ChatSenderModel sender;

  final String message;

  final String messageType;

  final String? attachment;

  /// Backend timestamps
  final DateTime? seenAt;

  final DateTime? createdAt;

  /// Local UI state
  final bool isSending;

  const ChatMessageModel({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.sender,
    required this.message,
    required this.messageType,
    required this.attachment,
    required this.seenAt,
    required this.createdAt,
    this.isSending = false,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json["id"] ?? 0,
      conversationId: json["conversation_id"] ?? 0,
      senderId: json["sender_id"] ?? 0,
      sender: ChatSenderModel.fromJson(json["sender"] ?? {}),
      message: json["message"] ?? "",
      messageType: json["message_type"] ?? "text",
      attachment: json["attachment"],
      seenAt: json["seen_at"] != null
          ? DateTime.tryParse(json["seen_at"])
          : null,
      createdAt: json["created_at"] != null
          ? DateTime.tryParse(json["created_at"])
          : null,
    );
  }

  ChatMessageModel copyWith({
    int? id,
    int? conversationId,
    int? senderId,
    ChatSenderModel? sender,
    String? message,
    String? messageType,
    String? attachment,
    DateTime? seenAt,
    DateTime? createdAt,
    bool? isSending,
  }) {
    return ChatMessageModel(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      senderId: senderId ?? this.senderId,
      sender: sender ?? this.sender,
      message: message ?? this.message,
      messageType: messageType ?? this.messageType,
      attachment: attachment ?? this.attachment,
      seenAt: seenAt ?? this.seenAt,
      createdAt: createdAt ?? this.createdAt,
      isSending: isSending ?? this.isSending,
    );
  }

  bool get isImage => messageType.toLowerCase() == "image";

  bool get isFile => messageType.toLowerCase() == "file";

  bool get isText => messageType.toLowerCase() == "text";

  bool get isSeen => seenAt != null;
}
