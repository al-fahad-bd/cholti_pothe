import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/profile_controller.dart';
import '../../../core/models/user_profile_model.dart';
import '../../../core/services/user_profile_service.dart';
import '../../../routes/app_routes.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  static const Color accentColor = Color(0xFF2ECC71);
  static const Color cardColor = Color(0xFF1E351E);
  static const Color bgColor = Color(0xFF0D1B0D);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final profileService = UserProfileService.to;
      final isComplete = profileService.isProfileComplete;
      final profile = profileService.profile.value;
      final isLoading = profileService.isLoading.value;

      if (isLoading && profile == null) {
        return const Center(
          child: CircularProgressIndicator(color: accentColor),
        );
      }

      return SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            // ─── Profile Header (Avatar + Name) ────────────────────
            _buildProfileHeader(isComplete, profile),

            const SizedBox(height: 24),

            // ─── Incomplete Banner ──────────────────────────────────
            if (!isComplete) _buildIncompleteBanner(),

            // ─── Stats Row ─────────────────────────────────────────
            if (isComplete) ...[
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatItem('স্থান দর্শন', '১৪টি'),
                  _buildStatItem('অডিও শ্রবণ', '৯টি'),
                  _buildStatItem('অর্জনসমূহ', '৫টি'),
                ],
              ),
              const SizedBox(height: 28),
            ],

            // ─── Profile Info Card (if complete) ───────────────────
            if (isComplete && profile != null) _buildProfileInfoCard(profile),

            if (isComplete) const SizedBox(height: 24),

            // ─── Settings Card ─────────────────────────────────────
            _buildSettingsCard(),
            const SizedBox(height: 24),
          ],
        ),
      );
    });
  }

  // ─── Profile Header ─────────────────────────────────────────────────────────
  Widget _buildProfileHeader(bool isComplete, UserProfile? profile) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            // Avatar Circle
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: accentColor, width: 3),
                color: const Color(0xFF274D27),
              ),
              child: ClipOval(child: _buildAvatar(isComplete, profile)),
            ),
            // Edit button overlay
            GestureDetector(
              onTap: () => Get.toNamed(Routes.editProfile),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: accentColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, color: Colors.black, size: 16),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          isComplete && profile != null && profile.displayName.isNotEmpty
              ? profile.displayName
              : 'অতিথি ব্যবহারকারী',
          style: GoogleFonts.hindSiliguri(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (isComplete)
          Text(
            'সদস্যপদ: ভ্রমণকারী স্তর ৪',
            style: GoogleFonts.hindSiliguri(
              color: accentColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          )
        else
          Text(
            'প্রোফাইল সম্পন্ন করুন',
            style: GoogleFonts.hindSiliguri(
              color: Colors.white38,
              fontSize: 13,
            ),
          ),
        if (isComplete) ...[
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: const SizedBox(
              width: 200,
              height: 6,
              child: LinearProgressIndicator(
                value: 0.65,
                backgroundColor: Colors.white10,
                valueColor: AlwaysStoppedAnimation<Color>(accentColor),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'পরবর্তী স্তরের জন্য ৩৫০ পয়েন্ট প্রয়োজন',
            style: GoogleFonts.hindSiliguri(
              color: Colors.white38,
              fontSize: 11,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildAvatar(bool isComplete, UserProfile? profile) {
    if (isComplete &&
        profile != null &&
        profile.photoPath != null &&
        profile.photoPath!.isNotEmpty) {
      // Local photo
      return Image.file(
        File(profile.photoPath!),
        fit: BoxFit.cover,
        width: 96,
        height: 96,
        errorBuilder: (context, error, stackTrace) =>
            _buildDefaultAvatarContent(isComplete, profile),
      );
    }
    return _buildDefaultAvatarContent(isComplete, profile);
  }

  Widget _buildDefaultAvatarContent(bool isComplete, UserProfile? profile) {
    if (!isComplete || profile == null || profile.displayName.isEmpty) {
      // Empty state — show person add icon
      return const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person_add_alt_1_rounded, color: Colors.white54, size: 36),
        ],
      );
    }
    // Show initial letter
    return Center(
      child: Text(
        profile.avatarInitial,
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 36,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ─── Incomplete Profile Banner ───────────────────────────────────────────────
  Widget _buildIncompleteBanner() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                accentColor.withValues(alpha: 0.15),
                accentColor.withValues(alpha: 0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: accentColor.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      color: accentColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'আপনার প্রোফাইল অসম্পূর্ণ',
                          style: GoogleFonts.hindSiliguri(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'ভ্রমণ অভিজ্ঞতা ব্যক্তিগত করতে প্রোফাইল সম্পন্ন করুন।',
                          style: GoogleFonts.hindSiliguri(
                            color: Colors.white54,
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Progress dots
              Row(
                children: [
                  _buildProfileStep(Icons.camera_alt_outlined, 'ছবি', false),
                  _buildStepConnector(),
                  _buildProfileStep(Icons.badge_outlined, 'নাম', false),
                  _buildStepConnector(),
                  _buildProfileStep(Icons.phone_outlined, 'ফোন', false),
                  _buildStepConnector(),
                  _buildProfileStep(Icons.cake_outlined, 'জন্মদিন', false),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.toNamed(Routes.editProfile),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'প্রোফাইল সম্পন্ন করুন',
                        style: GoogleFonts.hindSiliguri(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildProfileStep(IconData icon, String label, bool done) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: done ? accentColor : accentColor.withValues(alpha: 0.1),
            shape: BoxShape.circle,
            border: Border.all(color: done ? accentColor : Colors.white24),
          ),
          child: Icon(
            icon,
            color: done ? Colors.black : Colors.white38,
            size: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.hindSiliguri(
            color: done ? accentColor : Colors.white38,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildStepConnector() {
    return Expanded(
      child: Container(
        height: 1,
        margin: const EdgeInsets.only(bottom: 18),
        color: Colors.white10,
      ),
    );
  }

  // ─── Profile Info Card ───────────────────────────────────────────────────────
  Widget _buildProfileInfoCard(UserProfile profile) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          if (profile.phone != null && profile.phone!.isNotEmpty)
            _buildInfoTile(Icons.phone_outlined, 'ফোন নম্বর', profile.phone!),
          if (profile.phone != null && profile.phone!.isNotEmpty)
            const Divider(color: Colors.white10, height: 1),
          if (profile.birthday != null)
            _buildInfoTile(
              Icons.cake_outlined,
              'জন্মদিন',
              '${profile.birthday!.day}/${profile.birthday!.month}/${profile.birthday!.year}',
            ),
          if (profile.birthday != null)
            const Divider(color: Colors.white10, height: 1),
          if (profile.address != null && profile.address!.isNotEmpty)
            _buildInfoTile(
              Icons.location_on_outlined,
              'ঠিকানা',
              profile.address!,
            ),
          // Edit button row
          ListTile(
            onTap: () => Get.toNamed(Routes.editProfile),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.edit_outlined, color: Colors.white70),
            title: Text(
              'প্রোফাইল সম্পাদনা করুন',
              style: GoogleFonts.hindSiliguri(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            trailing: const Icon(
              Icons.chevron_right,
              color: Colors.white24,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.white70),
      title: Text(
        label,
        style: GoogleFonts.hindSiliguri(color: Colors.white54, fontSize: 12),
      ),
      subtitle: Text(
        value,
        style: GoogleFonts.hindSiliguri(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // ─── Settings Card ──────────────────────────────────────────────────────────
  Widget _buildSettingsCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Obx(
            () => _buildSettingToggle(
              Icons.gps_fixed,
              'উচ্চ নির্ভুলতা জিপিএস',
              controller.gpsHighAccuracy.value,
              controller.toggleGpsHighAccuracy,
            ),
          ),
          const Divider(color: Colors.white10, height: 1),
          Obx(
            () => _buildSettingToggle(
              Icons.play_circle_fill,
              'স্বয়ংক্রিয় অডিও চালু',
              controller.autoPlayAudio.value,
              controller.toggleAutoPlayAudio,
            ),
          ),
          const Divider(color: Colors.white10, height: 1),
          _buildSettingTile(
            Icons.language,
            'ভাষা পরিবর্তন',
            'বাংলা (BN)',
            () {},
          ),
          const Divider(color: Colors.white10, height: 1),
          _buildSettingTile(
            Icons.info_outline,
            'অ্যাপ সম্পর্কে',
            'v1.0.2',
            () {},
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              color: accentColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.hindSiliguri(
              color: Colors.white60,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingToggle(
    IconData icon,
    String title,
    bool val,
    ValueChanged<bool> onChanged,
  ) {
    return SwitchListTile(
      value: val,
      onChanged: onChanged,
      activeThumbColor: accentColor,
      activeTrackColor: accentColor.withValues(alpha: 0.3),
      inactiveThumbColor: Colors.white54,
      inactiveTrackColor: Colors.white10,
      contentPadding: EdgeInsets.zero,
      secondary: Icon(icon, color: Colors.white70),
      title: Text(
        title,
        style: GoogleFonts.hindSiliguri(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildSettingTile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.white70),
      title: Text(
        title,
        style: GoogleFonts.hindSiliguri(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            subtitle,
            style: GoogleFonts.poppins(color: Colors.white38, fontSize: 13),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: Colors.white24, size: 20),
        ],
      ),
    );
  }
}
