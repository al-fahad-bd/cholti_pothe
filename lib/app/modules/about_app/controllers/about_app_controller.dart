import 'package:get/get.dart';

import '../../../routes/app_routes.dart';

class AboutAppController extends GetxController {
  void startJourney() {
    Get.toNamed(Routes.onboarding);
  }
}
