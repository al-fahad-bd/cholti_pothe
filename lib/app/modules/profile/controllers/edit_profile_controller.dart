import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/models/user_profile_model.dart';
import '../../../core/services/firebase_auth_service.dart';
import '../../../core/services/user_profile_service.dart';

class EditProfileController extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  final RxString photoPath = ''.obs;
  final Rx<DateTime?> birthday = Rx<DateTime?>(null);
  final RxBool isSaving = false.obs;

  final _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    _loadExistingProfile();
  }

  void _loadExistingProfile() {
    final profile = UserProfileService.to.profile.value;
    if (profile != null) {
      nameController.text = profile.displayName;
      phoneController.text = profile.phone ?? '';
      addressController.text = profile.address ?? '';
      photoPath.value = profile.photoPath ?? '';
      birthday.value = profile.birthday;
    }
  }

  Future<void> pickPhotoFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 800,
        maxHeight: 800,
      );
      if (image != null) {
        photoPath.value = image.path;
      }
    } catch (e) {
      Get.snackbar(
        'ত্রুটি',
        'ছবি নির্বাচন করতে পারা যায়নি।',
        backgroundColor: const Color(0xFF1E351E),
        colorText: Colors.white,
      );
    }
  }

  Future<void> pickPhotoFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
        maxWidth: 800,
        maxHeight: 800,
      );
      if (image != null) {
        photoPath.value = image.path;
      }
    } catch (e) {
      Get.snackbar(
        'ত্রুটি',
        'ক্যামেরা ব্যবহার করা যায়নি।',
        backgroundColor: const Color(0xFF1E351E),
        colorText: Colors.white,
      );
    }
  }

  Future<void> selectBirthday(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: birthday.value ?? DateTime(1995, 1, 1),
      firstDate: DateTime(1940),
      lastDate: now,
      builder: (ctx, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF2ECC71),
              onPrimary: Colors.black,
              surface: Color(0xFF1E351E),
              onSurface: Colors.white,
            ),
            dialogTheme: const DialogThemeData(
              backgroundColor: Color(0xFF0D1B0D),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      birthday.value = picked;
    }
  }

  Future<void> saveProfile() async {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      Get.snackbar(
        'নাম প্রয়োজন',
        'অনুগ্রহ করে আপনার নাম লিখুন।',
        backgroundColor: const Color(0xFF1E351E),
        colorText: Colors.white,
        icon: const Icon(Icons.warning_amber_rounded, color: Color(0xFF2ECC71)),
      );
      return;
    }

    isSaving.value = true;
    try {
      final uid = await FirebaseAuthService.to.getUid();
      if (uid == null) {
        // Try sign in again
        await FirebaseAuthService.to.signInAnonymously();
      }
      final finalUid =
          uid ?? FirebaseAuthService.to.currentUser.value?.uid ?? 'local_user';

      final existing = UserProfileService.to.profile.value;
      final updated = UserProfile(
        uid: finalUid,
        displayName: name,
        photoPath: photoPath.value.isEmpty ? null : photoPath.value,
        phone: phoneController.text.trim().isEmpty
            ? null
            : phoneController.text.trim(),
        birthday: birthday.value,
        address: addressController.text.trim().isEmpty
            ? null
            : addressController.text.trim(),
        createdAt: existing?.createdAt,
        updatedAt: DateTime.now(),
      );

      final success = await UserProfileService.to.saveProfile(updated);

      if (success) {
        Get.back();
        Get.snackbar(
          'সফল! 🎉',
          'আপনার প্রোফাইল সংরক্ষণ হয়েছে।',
          backgroundColor: const Color(0xFF1E351E),
          colorText: Colors.white,
          icon: const Icon(Icons.check_circle_outline, color: Color(0xFF2ECC71)),
          duration: const Duration(seconds: 3),
        );
      } else {
        Get.snackbar(
          'ত্রুটি',
          'প্রোফাইল সংরক্ষণ করা যায়নি। আবার চেষ্টা করুন।',
          backgroundColor: const Color(0xFF1E351E),
          colorText: Colors.white,
        );
      }
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.onClose();
  }
}
