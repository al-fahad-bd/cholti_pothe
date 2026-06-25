import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  var progress = 0.0.obs;

  static const String _onboardingDoneKey = 'onboarding_completed';

  @override
  void onInit() {
    super.onInit();
    startLoading();
  }

  void startLoading() async {
    // Simulate a loading process
    for (var i = 1; i <= 100; i++) {
      await Future.delayed(const Duration(milliseconds: 30));
      progress.value = i / 100;
    }

    // Check if user has already completed onboarding
    final prefs = await SharedPreferences.getInstance();
    final onboardingDone = prefs.getBool(_onboardingDoneKey) ?? false;

    if (onboardingDone) {
      // Returning user — go straight to dashboard
      Get.offNamed(Routes.dashboard);
    } else {
      // New user — go through welcome/onboarding flow
      Get.offNamed(Routes.welcome);
    }
  }
}
