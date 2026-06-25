import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/home_controller.dart';
import '../../../core/values/app_images.dart';
import '../../../core/services/user_profile_service.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  static const Color accentColor = Color(0xFF2ECC71);
  static const Color cardColor = Color(0xFF1E351E);

  String _getTimeBasedGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'শুভ সকাল';
    }
    if (hour >= 12 && hour < 17) {
      return 'শুভ দুপুর';
    }
    if (hour >= 17 && hour < 20) {
      return 'শুভ সন্ধ্যা';
    }
    return 'শুভ রাত্রি';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.transparent, // Inherits parent dashboard background
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              _buildHeader(),
              const SizedBox(height: 24),

              // Banner card
              _buildBannerCard(),
              const SizedBox(height: 24),

              // Quick Actions
              Text(
                'দ্রুত অ্যাকশন',
                style: GoogleFonts.hindSiliguri(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _buildQuickActionsGrid(),
              const SizedBox(height: 28),

              // Featured Carousel
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'শীর্ষ ঐতিহাসিক স্থান',
                    style: GoogleFonts.hindSiliguri(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'সবগুলো দেখুন',
                      style: GoogleFonts.hindSiliguri(
                        color: accentColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _buildFeaturedCarousel(),
              const SizedBox(height: 28),

              // Nearby places vertical list
              Text(
                'আপনার নিকটবর্তী ঐতিহ্য',
                style: GoogleFonts.hindSiliguri(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _buildNearbyList(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final greeting = _getTimeBasedGreeting();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              final profileName =
                  UserProfileService.to.profile.value?.displayName ?? '';
              final displayName =
                  profileName.trim().isNotEmpty ? profileName.trim() : 'বন্ধু';
              return Text(
                '$greeting, $displayName!',
                style: GoogleFonts.hindSiliguri(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              );
            }),
            const SizedBox(height: 4),
            Row(
              children: [
                // Pulse Green Dot
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: accentColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Obx(
                  () => Text(
                    controller.currentLocationLabel.value,
                    style: GoogleFonts.hindSiliguri(
                      color: Colors.white60,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        // Notification bell / profile shortcut
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: cardColor,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white10),
          ),
          child: const Icon(
            Icons.notifications_outlined,
            color: Colors.white,
            size: 22,
          ),
        ),
      ],
    );
  }

  Widget _buildBannerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2ECC71), Color(0xFF1E8449)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: 0.25),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              'LIVE EXPLORATION',
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'চলতি পথে ইতিহাস জানুন',
            style: GoogleFonts.hindSiliguri(
              color: Colors.black,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'ঐতিহাসিক স্থানগুলোর কাছাকাছি গেলেই অডিও গাইড স্বয়ংক্রিয়ভাবে চালু হবে।',
            style: GoogleFonts.hindSiliguri(
              color: Colors.black54,
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              elevation: 0,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'অডিও ট্যুর শুরু করুন',
                  style: GoogleFonts.hindSiliguri(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.play_arrow, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsGrid() {
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(
            Icons.near_me_outlined,
            'নিকটবর্তী স্থান',
            () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionCard(
            Icons.qr_code_scanner_outlined,
            'কিউআর স্ক্যান',
            () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionCard(
            Icons.audiotrack_outlined,
            'অডিও গাইড',
            () {},
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: accentColor, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: GoogleFonts.hindSiliguri(
                color: Colors.white70,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedCarousel() {
    final List<Map<String, dynamic>> featuredItems = [
      {
        'title': 'আতিয়া মসজিদ',
        'location': 'টাঙ্গাইল',
        'year': '১৬০৯ খ্রি.',
        'image': 'yes',
      },
      {
        'title': 'লালবাগ কেল্লা',
        'location': 'লালবাগ, ঢাকা',
        'year': '১৬৭৮ খ্রি.',
        'image': 'no',
        'gradient': [const Color(0xFFE67E22), const Color(0xFFD35400)],
      },
      {
        'title': 'সোমপুর মহাবিহার',
        'location': 'নওগাঁ',
        'year': '৮ম শতক',
        'image': 'no',
        'gradient': [const Color(0xFF1ABC9C), const Color(0xFF16A085)],
      },
    ];

    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: featuredItems.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final item = featuredItems[index];
          final hasImage = item['image'] == 'yes';

          return Container(
            width: 280,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white10),
              image: hasImage
                  ? const DecorationImage(
                      image: AssetImage(AppImages.atiyaMosque),
                      fit: BoxFit.cover,
                    )
                  : null,
              gradient: !hasImage
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: item['gradient'] as List<Color>,
                    )
                  : null,
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.2),
                    Colors.black.withValues(alpha: 0.75),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      item['year']!,
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['title']!,
                    style: GoogleFonts.hindSiliguri(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.white54,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item['location']!,
                        style: GoogleFonts.hindSiliguri(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNearbyList() {
    final List<Map<String, String>> nearbyItems = [
      {
        'title': 'তারা মসজিদ',
        'distance': '১.৫ কি.মি. দূরে',
        'type': 'মসজিদ • মোঘল আমল',
      },
      {
        'title': 'আহসান মঞ্জিল',
        'distance': '৩.৫ কি.মি. দূরে',
        'type': 'প্রাসাদ • ১৮৭২ খ্রি.',
      },
      {
        'title': 'কার্জন হল',
        'distance': '২.২ কি.মি. দূরে',
        'type': 'ঐতিহাসিক ভবন • ১৯০৪ খ্রি.',
      },
    ];

    return Column(
      children: nearbyItems.map((item) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white10),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.explore_outlined,
                  color: accentColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title']!,
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['type']!,
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    item['distance']!,
                    style: GoogleFonts.hindSiliguri(
                      color: accentColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.headphones_rounded,
                        color: Colors.white30,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'ট্যুর',
                        style: GoogleFonts.hindSiliguri(
                          color: Colors.white30,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
