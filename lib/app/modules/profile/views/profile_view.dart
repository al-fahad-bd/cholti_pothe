import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  static const Color accentColor = Color(0xFF2ECC71);
  static const Color cardColor = Color(0xFF1E351E);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 10),
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: accentColor, width: 3),
                  color: const Color(0xFF274D27),
                ),
                child: Center(
                  child: Text(
                    'স',
                    style: GoogleFonts.hindSiliguri(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: accentColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, color: Colors.black, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'সাকিব আহমেদ',
            style: GoogleFonts.hindSiliguri(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'সদস্যপদ: ভ্রমণকারী স্তর ৪',
            style: GoogleFonts.hindSiliguri(
              color: accentColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Column(
            children: [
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
          ),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem('স্থান দর্শন', '১৪টি'),
              _buildStatItem('অডিও শ্রবণ', '৯টি'),
              _buildStatItem('অর্জনসমূহ', '৫টি'),
            ],
          ),
          const SizedBox(height: 32),
          Container(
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
          ),
          const SizedBox(height: 24),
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

  Widget _buildSettingToggle(IconData icon, String title, bool val, ValueChanged<bool> onChanged) {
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

  Widget _buildSettingTile(IconData icon, String title, String subtitle, VoidCallback onTap) {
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
            style: GoogleFonts.poppins(
              color: Colors.white38,
              fontSize: 13,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: Colors.white24, size: 20),
        ],
      ),
    );
  }
}
