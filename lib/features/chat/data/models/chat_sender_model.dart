class ChatSenderModel {
  final int id;
  final String name;
  final String role;

  const ChatSenderModel({
    required this.id,
    required this.name,
    required this.role,
  });

  factory ChatSenderModel.fromJson(Map<String, dynamic> json) {
    return ChatSenderModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      role: json["role"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "role": role,
    };
  }
}