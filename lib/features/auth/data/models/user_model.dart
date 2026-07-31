class UserModel {
  final int id;
  final String name;
  final String email;

  final int roleId;
  final String role;
  final String roleName;

  final String phone;
  final String gender;
  final String dob;

  final String address;
  final double latitude;
  final double longitude;

  final String city;
  final String state;
  final String country;
  final String pincode;

  final String profilePhotoUrl;
  final String createdAt;

  final bool isBlocked;
  final String? blockedAt;
  final String? blockReason;

  final List<String> permissions;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.roleId,
    required this.role,
    required this.roleName,
    required this.phone,
    required this.gender,
    required this.dob,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.city,
    required this.state,
    required this.country,
    required this.pincode,
    required this.profilePhotoUrl,
    required this.createdAt,
    required this.isBlocked,
    this.blockedAt,
    this.blockReason,
    required this.permissions,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      email: json["email"] ?? "",

      roleId: json["role_id"] ?? 0,
      role: json["role"] ?? "",
      roleName: json["role_name"] ?? "",

      phone: json["phone"] ?? "",
      gender: json["gender"] ?? "",
      dob: json["dob"] ?? "",

      address: json["address"] ?? "",
      latitude: double.tryParse(json["latitude"]?.toString() ?? "") ?? 0,
      longitude: double.tryParse(json["longitude"]?.toString() ?? "") ?? 0,

      city: json["city"] ?? "",
      state: json["state"] ?? "",
      country: json["country"] ?? "",
      pincode: json["pincode"] ?? "",

      profilePhotoUrl: json["profile_photo_url"] ?? "",
      createdAt: json["created_at"] ?? "",

      isBlocked: json["is_blocked"] ?? false,
      blockedAt: json["blocked_at"],
      blockReason: json["block_reason"],

      permissions: List<String>.from(json["permissions"] ?? const []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "role_id": roleId,
      "role": role,
      "role_name": roleName,
      "phone": phone,
      "gender": gender,
      "dob": dob,
      "address": address,
      "latitude": latitude,
      "longitude": longitude,
      "city": city,
      "state": state,
      "country": country,
      "pincode": pincode,
      "profile_photo_url": profilePhotoUrl,
      "created_at": createdAt,
      "is_blocked": isBlocked,
      "blocked_at": blockedAt,
      "block_reason": blockReason,
      "permissions": permissions,
    };
  }

  /// Returns true if the user has uploaded a profile photo.
  bool get hasProfilePhoto => profilePhotoUrl.isNotEmpty;

  /// Returns the complete formatted address.
  String get fullAddress => [
    address,
    city,
    state,
    country,
    pincode,
  ].where((value) => value.isNotEmpty).join(", ");
}
