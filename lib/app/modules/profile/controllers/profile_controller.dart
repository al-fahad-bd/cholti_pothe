import 'package:get/get.dart';
import '../../../core/services/user_profile_service.dart';
import '../../../core/models/user_profile_model.dart';

class ProfileController extends GetxController {
  final gpsHighAccuracy = true.obs;
  final autoPlayAudio = false.obs;

  UserProfileService get _profileService => UserProfileService.to;

  UserProfile? get profile => _profileService.profile.value;
  bool get isProfileComplete => _profileService.isProfileComplete;
  bool get isLoading => _profileService.isLoading.value;

  void toggleGpsHighAccuracy(bool value) {
    gpsHighAccuracy.value = value;
  }

  void toggleAutoPlayAudio(bool value) {
    autoPlayAudio.value = value;
  }

  Future<void> refreshProfile() async {
    await _profileService.loadProfile();
  }
}

