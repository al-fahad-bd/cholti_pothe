import 'dart:convert';
import 'dart:developer';

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {
  final currentLocationLabel = 'লোকেশন লোড হচ্ছে...'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCurrentLocationName();
  }

  Future<void> _loadCurrentLocationName() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        currentLocationLabel.value = 'লোকেশন সার্ভিস বন্ধ';
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        currentLocationLabel.value = 'লোকেশন অনুমতি প্রয়োজন';
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      final label = await _reverseGeocodeFromOsm(
        latitude: position.latitude,
        longitude: position.longitude,
      );
      currentLocationLabel.value = label ?? 'অবস্থান পাওয়া যায়নি';
    } catch (e) {
      // Helpful while diagnosing device/network geocoding issues.
      log('Reverse geocoding failed: $e');
      currentLocationLabel.value = 'অবস্থান পাওয়া যায়নি';
    }
  }

  Future<String?> _reverseGeocodeFromOsm({
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.parse(
      'https://nominatim.openstreetmap.org/reverse?format=jsonv2&lat=$latitude&lon=$longitude&accept-language=bn',
    );

    final response = await http.get(
      uri,
      headers: const {'User-Agent': 'cholti-pothe/1.0 (reverse geocoding)'},
    );

    if (response.statusCode != 200) {
      return null;
    }

    final body = jsonDecode(response.body);

    if (body is! Map<String, dynamic>) {
      return null;
    }

    final address = body['address'];
    if (address is! Map<String, dynamic>) {
      return null;
    }

    final area = _firstNonEmpty([
      address['suburb']?.toString(),
      address['neighbourhood']?.toString(),
      address['quarter']?.toString(),
      address['village']?.toString(),
      address['town']?.toString(),
      address['city_district']?.toString(),
    ]);
    final city = _firstNonEmpty([
      address['city']?.toString(),
      address['town']?.toString(),
      address['municipality']?.toString(),
      address['state_district']?.toString(),
      address['state']?.toString(),
      address['country']?.toString(),
    ]);

    if (area != null && city != null && area != city) {
      return '$area, $city';
    }
    return area ?? city;
  }

  String? _firstNonEmpty(List<String?> values) {
    for (final value in values) {
      if (value != null && value.trim().isNotEmpty) {
        return value.trim();
      }
    }
    return null;
  }
}
