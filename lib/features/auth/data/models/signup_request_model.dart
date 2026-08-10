class SignupRequestModel {
  SignupRequestModel({
    this.fullName,
    this.email,
    this.password,

    // Personal
    this.phone,
    this.dateOfBirth,
    this.gender,

    // Address
    this.address,
    this.country,
    this.state,
    this.city,
    this.pincode,

    // Professional
    this.categoryId,
    this.professionalTitle,
    this.yearsOfExperience,
    this.qualification,
    this.registrationNumber,
    this.officeName,
    this.workType,
    this.consultationModes,
    this.consultationFee,
    this.followUpFee,
    this.emergencyCharges,
  });

  // ==================================================
  // Account Information
  // ==================================================

  String? fullName;
  String? email;
  String? password;

  // ==================================================
  // Personal Information
  // ==================================================

  String? phone;
  String? dateOfBirth;
  String? gender;

  // ==================================================
  // Address Information
  // ==================================================

  String? address;
  String? country;
  String? state;
  String? city;
  String? pincode;

  // ==================================================
  // Professional Information
  // ==================================================

  /// Selected category ID from /categories API.
  int? categoryId;

  String? professionalTitle;

  int? yearsOfExperience;

  String? qualification;

  String? registrationNumber;

  String? officeName;

  /// Independent / Hospital / Firm / Both
  String? workType;

  /// In-person / Online (Video/Audio) / Chat
  ///
  /// Multiple modes can be selected.
  List<String>? consultationModes;

  double? consultationFee;

  double? followUpFee;

  double? emergencyCharges;

  // ==================================================
  // Copy With
  // ==================================================

  SignupRequestModel copyWith({
    String? fullName,
    String? email,
    String? password,

    // Personal
    String? phone,
    String? dateOfBirth,
    String? gender,

    // Address
    String? address,
    String? country,
    String? state,
    String? city,
    String? pincode,

    // Professional
    int? categoryId,
    String? professionalTitle,
    int? yearsOfExperience,
    String? qualification,
    String? registrationNumber,
    String? officeName,
    String? workType,
    List<String>? consultationModes,
    double? consultationFee,
    double? followUpFee,
    double? emergencyCharges,
  }) {
    return SignupRequestModel(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,

      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,

      address: address ?? this.address,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      pincode: pincode ?? this.pincode,

      categoryId: categoryId ?? this.categoryId,
      professionalTitle: professionalTitle ?? this.professionalTitle,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      qualification: qualification ?? this.qualification,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      officeName: officeName ?? this.officeName,
      workType: workType ?? this.workType,
      consultationModes: consultationModes ?? this.consultationModes,
      consultationFee: consultationFee ?? this.consultationFee,
      followUpFee: followUpFee ?? this.followUpFee,
      emergencyCharges: emergencyCharges ?? this.emergencyCharges,
    );
  }

  // ==================================================
  // JSON
  // ==================================================

  Map<String, dynamic> toJson() {
    return {
      // Account
      'full_name': fullName,
      'email': email,
      'password': password,

      // Personal
      'phone': phone,
      'date_of_birth': dateOfBirth,
      'gender': gender,

      // Address
      'address': address,
      'country': country,
      'state': state,
      'city': city,
      'pincode': pincode,

      // Professional
      'category_id': categoryId,
      'professional_title': professionalTitle,
      'years_of_experience': yearsOfExperience,
      'qualification': qualification,
      'registration_number': registrationNumber,
      'office_name': officeName,
      'work_type': workType,
      'consultation_modes': consultationModes,
      'consultation_fee': consultationFee,
      'follow_up_fee': followUpFee,
      'emergency_charges': emergencyCharges,
    };
  }
}
