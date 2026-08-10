class AppointmentCategoryModel {
  const AppointmentCategoryModel({
    required this.id,
    required this.name,
    required this.logo,
    required this.isActive,
    required this.users,
  });

  final int id;
  final String name;
  final String logo;
  final bool isActive;
  final int users;

  factory AppointmentCategoryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AppointmentCategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      logo: json['logo'] ?? '',
      isActive: json['active'] ?? false,
      users: json['users'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'active': isActive,
      'users': users,
    };
  }
}