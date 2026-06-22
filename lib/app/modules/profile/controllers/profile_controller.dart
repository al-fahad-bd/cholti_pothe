import 'package:get/get.dart';

class ProfileController extends GetxController {
  final gpsHighAccuracy = true.obs;
  final autoPlayAudio = false.obs;

  void toggleGpsHighAccuracy(bool value) {
    gpsHighAccuracy.value = value;
  }

  void toggleAutoPlayAudio(bool value) {
    autoPlayAudio.value = value;
  }
}
