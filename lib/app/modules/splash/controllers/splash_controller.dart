import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  var progress = 0.0.obs;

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
    // Navigate to Home or Login after loading
    Get.offNamed(Routes.welcome);
  }
}
