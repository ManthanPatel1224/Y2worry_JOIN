class ChatParticipantModel {
  final int id;

  final String name;

  final String role;

  /// Backend
  final String? lastReadAt;

  /// Future Backend Fields
  final String? profilePhoto;

  final String? specialization;

  final String? title;

  const ChatParticipantModel({
    required this.id,
    required this.name,
    required this.role,
    this.lastReadAt,
    this.profilePhoto,
    this.specialization,
    this.title,
  });

  factory ChatParticipantModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ChatParticipantModel(
      id: json["id"] ?? 0,

      name: json["name"] ?? "",

      role: json["role"] ?? "",

      lastReadAt: json["last_read_at"],

      profilePhoto: json["profile_photo"],

      specialization: json["specialization"],

      title: json["title"],
    );
  }
}