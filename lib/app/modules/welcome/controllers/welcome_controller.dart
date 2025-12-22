import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class WelcomeController extends GetxController {
  var selectedLanguage = 'BN'.obs;

  void changeLanguage(String lang) {
    selectedLanguage.value = lang;
    // Logic for locale change would go here
  }

  void startJourney() {
    // Navigate to onboarding screen
    Get.toNamed(Routes.onboarding);
  }

  void openAboutApp() {
    // Navigate to about screen or show dialog
  }
}
