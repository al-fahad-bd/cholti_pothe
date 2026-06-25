import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});

  static const Color bgColor = Color(0xFF0D1B0D);
  static const Color accentColor = Color(0xFF2ECC71);
  static const Color cardColor = Color(0xFF1E351E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'ব্যক্তিগত তথ্য',
          style: GoogleFonts.hindSiliguri(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Obx(() => controller.isSaving.value
              ? const Padding(
                  padding: EdgeInsets.all(14),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: accentColor,
                    ),
                  ),
                )
              : TextButton(
                  onPressed: controller.saveProfile,
                  child: Text(
                    'সংরক্ষণ',
                    style: GoogleFonts.hindSiliguri(
                      color: accentColor,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ─── Avatar Picker ────────────────────────────────────────
            _buildAvatarSection(context),
            const SizedBox(height: 32),

            // ─── Form Fields ──────────────────────────────────────────
            _buildSectionLabel('মূল তথ্য'),
            const SizedBox(height: 12),
            _buildTextField(
              controller: controller.nameController,
              label: 'পূর্ণ নাম',
              hint: 'আপনার নাম লিখুন',
              icon: Icons.badge_outlined,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: controller.phoneController,
              label: 'ফোন নম্বর',
              hint: '+880 1X-XXXX-XXXX',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 24),

            _buildSectionLabel('আরও তথ্য'),
            const SizedBox(height: 12),

            // Birthday picker
            Obx(() => _buildDatePickerField(context)),
            const SizedBox(height: 12),

            _buildTextField(
              controller: controller.addressController,
              label: 'ঠিকানা / অবস্থান',
              hint: 'আপনার শহর বা ঠিকানা',
              icon: Icons.location_on_outlined,
              maxLines: 2,
            ),
            const SizedBox(height: 40),

            // ─── Save Button ──────────────────────────────────────────
            Obx(() => SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: controller.isSaving.value
                        ? null
                        : controller.saveProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      foregroundColor: Colors.black,
                      disabledBackgroundColor: accentColor.withValues(alpha: 0.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: controller.isSaving.value
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.black,
                            ),
                          )
                        : Text(
                            'প্রোফাইল সংরক্ষণ করুন',
                            style: GoogleFonts.hindSiliguri(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                  ),
                )),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ─── Avatar Section ──────────────────────────────────────────────────────────
  Widget _buildAvatarSection(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => _showPhotoBottomSheet(context),
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              Obx(() {
                final path = controller.photoPath.value;
                return Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: accentColor, width: 3),
                    color: const Color(0xFF274D27),
                  ),
                  child: ClipOval(
                    child: path.isNotEmpty
                        ? Image.file(
                            File(path),
                            fit: BoxFit.cover,
                            width: 110,
                            height: 110,
                          )
                        : const Icon(
                            Icons.person_add_alt_1_rounded,
                            color: Colors.white38,
                            size: 48,
                          ),
                  ),
                );
              }),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accentColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: bgColor, width: 2),
                ),
                child: const Icon(Icons.camera_alt_rounded, color: Colors.black, size: 16),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => _showPhotoBottomSheet(context),
          child: Text(
            'ছবি পরিবর্তন করুন',
            style: GoogleFonts.hindSiliguri(
              color: accentColor,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  void _showPhotoBottomSheet(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Color(0xFF162A16),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'প্রোফাইল ছবি',
              style: GoogleFonts.hindSiliguri(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildPhotoOption(
                  Icons.photo_library_outlined,
                  'গ্যালারি',
                  () {
                    Get.back();
                    controller.pickPhotoFromGallery();
                  },
                ),
                _buildPhotoOption(
                  Icons.camera_alt_outlined,
                  'ক্যামেরা',
                  () {
                    Get.back();
                    controller.pickPhotoFromCamera();
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoOption(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(color: accentColor.withValues(alpha: 0.3)),
            ),
            child: Icon(icon, color: accentColor, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.hindSiliguri(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Section Label ──────────────────────────────────────────────────────────
  Widget _buildSectionLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        label,
        style: GoogleFonts.hindSiliguri(
          color: accentColor,
          fontSize: 13,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // ─── Text Field ─────────────────────────────────────────────────────────────
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        style: GoogleFonts.hindSiliguri(color: Colors.white, fontSize: 15),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white38, size: 20),
          labelText: label,
          labelStyle: GoogleFonts.hindSiliguri(color: Colors.white38, fontSize: 13),
          hintText: hint,
          hintStyle: GoogleFonts.hindSiliguri(color: Colors.white24, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
        cursorColor: accentColor,
      ),
    );
  }

  // ─── Date Picker Field ──────────────────────────────────────────────────────
  Widget _buildDatePickerField(BuildContext context) {
    final bd = controller.birthday.value;
    final display = bd != null
        ? '${bd.day.toString().padLeft(2, '0')}/${bd.month.toString().padLeft(2, '0')}/${bd.year}'
        : '';

    return GestureDetector(
      onTap: () => controller.selectBirthday(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          children: [
            const Icon(Icons.cake_outlined, color: Colors.white38, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'জন্মদিন',
                    style: GoogleFonts.hindSiliguri(
                      color: Colors.white38,
                      fontSize: 12,
                    ),
                  ),
                  if (display.isNotEmpty)
                    Text(
                      display,
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    )
                  else
                    Text(
                      'তারিখ নির্বাচন করুন',
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white24,
                        fontSize: 14,
                      ),
                    ),
                ],
              ),
            ),
            const Icon(Icons.calendar_today_outlined, color: accentColor, size: 18),
          ],
        ),
      ),
    );
  }
}
