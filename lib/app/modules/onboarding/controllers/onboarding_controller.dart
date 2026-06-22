import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import '../../../routes/app_routes.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;
  final totalPages = 3;

  void nextPage() {
    if (currentPage.value < totalPages - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // On last page, this will be handled by the location button
      requestLocationAndProceed();
    }
  }

  void onPageChanged(int page) {
    currentPage.value = page;
  }

  void skip() {
    Get.offAllNamed(Routes.dashboard);
  }

  Future<void> requestLocationAndProceed() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        // Get current position
        Position position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
          ),
        );
        debugPrint('📍 Location obtained!');
        debugPrint('🌍 Latitude: ${position.latitude}');
        debugPrint('🌍 Longitude: ${position.longitude}');
        debugPrint('🎯 Accuracy: ${position.accuracy} meters');
      } else {
        debugPrint('❌ Location permission denied');
      }

      Get.offAllNamed(Routes.dashboard);
    } catch (e) {
      debugPrint('⚠️ Error getting location: $e');
      Get.offAllNamed(Routes.dashboard);
    }
  }

  void skipLocation() {
    Get.offAllNamed(Routes.dashboard);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
