class LastMessageModel {
  final int id;
  final int conversationId;
  final int senderId;

  final String message;
  final String messageType;

  final String? attachment;
  final String? seenAt;
  final String createdAt;

  LastMessageModel({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.message,
    required this.messageType,
    required this.attachment,
    required this.seenAt,
    required this.createdAt,
  });

  factory LastMessageModel.fromJson(Map<String, dynamic> json) {
    return LastMessageModel(
      id: json["id"] ?? 0,
      conversationId: json["conversation_id"] ?? 0,
      senderId: json["sender_id"] ?? 0,
      message: json["message"] ?? "",
      messageType: json["message_type"] ?? "text",
      attachment: json["attachment"],
      seenAt: json["seen_at"],
      createdAt: json["created_at"] ?? "",
    );
  }

  bool get isImage {
    final type = messageType.toLowerCase();

    return type == "image" ||
        type == "photo" ||
        type == "jpg" ||
        type == "jpeg" ||
        type == "png";
  }

  bool get hasAttachment => attachment != null && attachment!.isNotEmpty;

  bool get isFile => hasAttachment && !isImage;
}
