import 'appointment_category_model.dart';
import 'appointment_user_model.dart';

class AppointmentProfessionalModel {
  const AppointmentProfessionalModel({
    required this.id,
    required this.user,
    required this.title,
    required this.specialization,
    required this.categoryId,
    required this.category,
    required this.subcategoryId,
    required this.experienceYears,
    required this.languages,
    required this.qualifications,
    required this.registrationNumber,
    required this.clinicName,
    required this.workType,
    required this.consultationModes,
  });

  final int id;

  final AppointmentUserModel user;

  final String title;
  final String specialization;

  final int categoryId;
  final AppointmentCategoryModel category;

  final int? subcategoryId;

  final int experienceYears;

  final String languages;

  final String qualifications;

  final String registrationNumber;

  final String clinicName;

  final String workType;

  final List<String> consultationModes;

  factory AppointmentProfessionalModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AppointmentProfessionalModel(
      id: json['id'] ?? 0,

      user: AppointmentUserModel.fromJson(
        json['user'] ?? {},
      ),

      title: json['title'] ?? '',

      specialization: json['specialization'] ?? '',

      categoryId: json['category_id'] ?? 0,

      category: AppointmentCategoryModel.fromJson(
        json['category'] ?? {},
      ),

      subcategoryId: json['subcategory_id'],

      experienceYears: json['experience_years'] ?? 0,

      languages: json['languages'] ?? '',

      qualifications: json['qualifications'] ?? '',

      registrationNumber: json['registration_number'] ?? '',

      clinicName: json['clinic_name'] ?? '',

      workType: json['work_type'] ?? '',

      consultationModes: List<String>.from(
        json['consultation_modes'] ?? [],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user.toJson(),
      'title': title,
      'specialization': specialization,
      'category_id': categoryId,
      'category': category.toJson(),
      'subcategory_id': subcategoryId,
      'experience_years': experienceYears,
      'languages': languages,
      'qualifications': qualifications,
      'registration_number': registrationNumber,
      'clinic_name': clinicName,
      'work_type': workType,
      'consultation_modes': consultationModes,
    };
  }
}