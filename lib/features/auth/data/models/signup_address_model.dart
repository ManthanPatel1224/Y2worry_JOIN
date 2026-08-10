class SignupAddressModel {
  const SignupAddressModel({
    this.fullAddress,
    this.city,
    this.state,
    this.country,
    this.countryCode,
    this.pincode,
    this.placeId,
    this.latitude,
    this.longitude,
  });

  final String? fullAddress;
  final String? city;
  final String? state;
  final String? country;
  final String? countryCode;
  final String? pincode;
  final String? placeId;
  final double? latitude;
  final double? longitude;

  SignupAddressModel copyWith({
    String? fullAddress,
    String? city,
    String? state,
    String? country,
    String? countryCode,
    String? pincode,
    String? placeId,
    double? latitude,
    double? longitude,
  }) {
    return SignupAddressModel(
      fullAddress: fullAddress ?? this.fullAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      countryCode: countryCode ?? this.countryCode,
      pincode: pincode ?? this.pincode,
      placeId: placeId ?? this.placeId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_address': fullAddress,
      'city': city,
      'state': state,
      'country': country,
      'country_code': countryCode,
      'pincode': pincode,
      'place_id': placeId,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
