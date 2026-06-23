import 'dart:async';

import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class ExploreController extends GetxController {
  final searchQuery = ''.obs;
  final mapController = MapController();
  final userLocation = Rxn<LatLng>();
  final userHeading = Rxn<double>();
  final isLocating = false.obs;

  StreamSubscription<Position>? _positionSubscription;
  StreamSubscription<CompassEvent>? _compassSubscription;
  static const double _followZoom = 18;

  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  @override
  void onInit() {
    super.onInit();
    _initializeLocationTracking();
    _initializeCompassTracking();
  }

  Future<void> _initializeLocationTracking() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever || permission == LocationPermission.denied) {
      return;
    }

    await _updateCurrentLocation(centerMap: true);

    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 5,
      ),
    ).listen((position) {
      userLocation.value = LatLng(position.latitude, position.longitude);
      _updateHeadingFromGps(position.heading);
    });
  }

  Future<void> recenterToUserLocation() async {
    isLocating.value = true;
    await _updateCurrentLocation(centerMap: true);
    isLocating.value = false;
  }

  Future<void> _updateCurrentLocation({required bool centerMap}) async {
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
        ),
      );

      final current = LatLng(position.latitude, position.longitude);
      userLocation.value = current;

      if (centerMap) {
        mapController.move(current, _followZoom);
      }
    } catch (_) {
      // Ignore transient GPS failures to keep map interaction responsive.
    }
  }

  void _initializeCompassTracking() {
    _compassSubscription = FlutterCompass.events?.listen((event) {
      _updateHeadingFromCompass(event.heading);
    });
  }

  void _updateHeadingFromCompass(double? rawHeading) {
    final normalized = _normalizeHeading(rawHeading);
    if (normalized != null) {
      userHeading.value = normalized;
    }
  }

  void _updateHeadingFromGps(double rawHeading) {
    // GPS heading gives a useful fallback when compass is unavailable.
    final normalized = _normalizeHeading(rawHeading);
    if (normalized != null) {
      userHeading.value = normalized;
    }
  }

  double? _normalizeHeading(double? heading) {
    if (heading == null || heading.isNaN || !heading.isFinite) return null;
    var value = heading % 360;
    if (value < 0) value += 360;
    return value;
  }

  @override
  void onClose() {
    _positionSubscription?.cancel();
    _compassSubscription?.cancel();
    super.onClose();
  }
}
