class ChatListModel {
  final int chatId;

  final int userId;

  final String userName;

  final String? userImage;

  final String? lastMessage;

  final String lastMessageTime;

  final int unreadCount;

  const ChatListModel({
    this.chatId = 0,
    this.userId = 0,
    this.userName = "",
    this.userImage,
    this.lastMessage,
    this.lastMessageTime = "",
    this.unreadCount = 0,
  });

  factory ChatListModel.fromJson(Map<String, dynamic> json) {
    return ChatListModel(
      chatId: json["chat_id"] ?? 0,

      userId: json["user_id"] ?? 0,

      userName: json["user_name"] ?? "",

      userImage: json["user_image"],

      lastMessage: json["last_message"],

      lastMessageTime: json["last_message_time"] ?? "",

      unreadCount: json["unread_count"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "chat_id": chatId,
      "user_id": userId,
      "user_name": userName,
      "user_image": userImage,
      "last_message": lastMessage,
      "last_message_time": lastMessageTime,
      "unread_count": unreadCount,
    };
  }

  ChatListModel copyWith({
    int? chatId,
    int? userId,
    String? userName,
    String? userImage,
    String? lastMessage,
    String? lastMessageTime,
    int? unreadCount,
  }) {
    return ChatListModel(
      chatId: chatId ?? this.chatId,

      userId: userId ?? this.userId,

      userName: userName ?? this.userName,

      userImage: userImage ?? this.userImage,

      lastMessage: lastMessage ?? this.lastMessage,

      lastMessageTime: lastMessageTime ?? this.lastMessageTime,

      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}