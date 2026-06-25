import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/services/firebase_auth_service.dart';
import '../../../routes/app_routes.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;
  final totalPages = 3;

  static const String _onboardingDoneKey = 'onboarding_completed';

  void nextPage() {
    if (currentPage.value < totalPages - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      requestLocationAndProceed();
    }
  }

  void onPageChanged(int page) {
    currentPage.value = page;
  }

  Future<void> skip() async {
    await _completeOnboarding();
  }

  Future<void> requestLocationAndProceed() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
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

      await _completeOnboarding();
    } catch (e) {
      debugPrint('⚠️ Error getting location: $e');
      await _completeOnboarding();
    }
  }

  Future<void> skipLocation() async {
    await _completeOnboarding();
  }

  /// Called by all exit paths: sign in anonymously, mark onboarding done, navigate.
  Future<void> _completeOnboarding() async {
    // 1. Mark onboarding as done
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingDoneKey, true);

    // 2. Anonymous Firebase sign-in (silent, non-blocking for UX)
    await FirebaseAuthService.to.signInAnonymously();

    // 3. Navigate to dashboard
    Get.offAllNamed(Routes.dashboard);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

