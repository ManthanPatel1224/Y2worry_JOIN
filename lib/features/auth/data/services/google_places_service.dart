import 'package:dio/dio.dart';

import '../models/signup_address_model.dart';

class GooglePlacesService {
  GooglePlacesService({required String apiKey, Dio? dio})
    : _apiKey = apiKey,
      _dio = dio ?? Dio();

  final String _apiKey;
  final Dio _dio;

  Future<SignupAddressModel?> getPlaceDetails({
    required String placeId,
    String? fallbackAddress,
    String? latitude,
    String? longitude,
  }) async {
    try {
      final response = await _dio.get(
        'https://maps.googleapis.com/maps/api/place/details/json',
        queryParameters: {
          'place_id': placeId,
          'fields': 'place_id,formatted_address,address_components,geometry',
          'key': _apiKey,
        },
      );

      final data = response.data;

      if (data is! Map<String, dynamic>) {
        return null;
      }

      if (data['status'] != 'OK') {
        return null;
      }

      final result = data['result'];

      if (result is! Map<String, dynamic>) {
        return null;
      }

      final components = result['address_components'];

      String? city;
      String? state;
      String? country;
      String? countryCode;
      String? pincode;

      if (components is List) {
        for (final component in components) {
          if (component is! Map<String, dynamic>) {
            continue;
          }

          final types = component['types'];

          if (types is! List) {
            continue;
          }

          final longName = component['long_name']?.toString();
          final shortName = component['short_name']?.toString();

          if (types.contains('locality')) {
            city = longName;
          } else if (types.contains('administrative_area_level_2') &&
              city == null) {
            city = longName;
          }

          if (types.contains('administrative_area_level_1')) {
            state = longName;
          }

          if (types.contains('country')) {
            country = longName;
            countryCode = shortName;
          }

          if (types.contains('postal_code')) {
            pincode = longName;
          }
        }
      }

      final geometry = result['geometry'];
      final location = geometry is Map<String, dynamic>
          ? geometry['location']
          : null;

      double? lat;
      double? lng;

      if (location is Map<String, dynamic>) {
        lat = _toDouble(location['lat']);
        lng = _toDouble(location['lng']);
      } else {
        lat = _toDouble(latitude);
        lng = _toDouble(longitude);
      }

      return SignupAddressModel(
        fullAddress: result['formatted_address']?.toString() ?? fallbackAddress,
        city: city,
        state: state,
        country: country,
        countryCode: countryCode,
        pincode: pincode,
        placeId: result['place_id']?.toString() ?? placeId,
        latitude: lat,
        longitude: lng,
      );
    } on DioException {
      return null;
    } catch (_) {
      return null;
    }
  }

  double? _toDouble(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(value.toString());
  }
}
