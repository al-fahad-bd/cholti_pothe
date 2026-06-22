import 'dart:async';

import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class ExploreController extends GetxController {
  final searchQuery = ''.obs;
  final mapController = MapController();
  final userLocation = Rxn<LatLng>();
  final isLocating = false.obs;

  StreamSubscription<Position>? _positionSubscription;
  static const double _followZoom = 17;

  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  @override
  void onInit() {
    super.onInit();
    _initializeLocationTracking();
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

  @override
  void onClose() {
    _positionSubscription?.cancel();
    super.onClose();
  }
}
