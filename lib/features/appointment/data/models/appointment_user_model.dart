class AppointmentUserModel {
  const AppointmentUserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
  });

  final int id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;

  factory AppointmentUserModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AppointmentUserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileImage: json['profile_image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profile_image': profileImage,
    };
  }
}