import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/dashboard_controller.dart';
import '../../home/views/home_view.dart';
import '../../../core/values/app_images.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  static const Color backgroundColor = Color(0xFF0D1B0D);
  static const Color accentColor = Color(0xFF2ECC71);
  static const Color cardColor = Color(0xFF1E351E);

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomeView(),
      const ExploreTab(),
      const SavedTab(),
      const ProfileTab(),
    ];

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Obx(() => SafeArea(
            bottom: false,
            child: IndexedStack(
              index: controller.selectedIndex.value,
              children: pages,
            ),
          )),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: const Color(0xFF162A16).withValues(alpha: 0.95),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
            border: Border(
              top: BorderSide(
                color: Colors.white.withValues(alpha: 0.05),
                width: 1,
              ),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(0, Icons.home_rounded, Icons.home_outlined, 'হোম'),
                  _buildNavItem(1, Icons.explore_rounded, Icons.explore_outlined, 'মানচিত্র'),
                  _buildNavItem(2, Icons.bookmark_rounded, Icons.bookmark_outline_rounded, 'সংরক্ষিত'),
                  _buildNavItem(3, Icons.person_rounded, Icons.person_outline_rounded, 'প্রোফাইল'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData selectedIcon, IconData unselectedIcon, String label) {
    final isSelected = controller.selectedIndex.value == index;
    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? accentColor.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : unselectedIcon,
              color: isSelected ? accentColor : Colors.white54,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.hindSiliguri(
                color: isSelected ? accentColor : Colors.white54,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- EXPLORE TAB ---
class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Map Mockup
        Positioned.fill(
          child: CustomPaint(
            painter: ExploreMapPainter(),
          ),
        ),
        // Overlay search and status bar
        Positioned(
          top: 20,
          left: 20,
          right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E351E).withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  style: GoogleFonts.hindSiliguri(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'ঐতিহাসিক স্থান খুঁজুন...',
                    hintStyle: GoogleFonts.hindSiliguri(color: Colors.white38),
                    icon: const Icon(Icons.search, color: DashboardView.accentColor),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // GPS Stats Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D1B0D).withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: DashboardView.accentColor.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: DashboardView.accentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'জিপিএস সক্রিয় (উচ্চ নির্ভুলতা)',
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Floating Heritage Sites Info card at bottom
        Positioned(
          bottom: 20,
          left: 20,
          right: 20,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E351E).withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: DashboardView.accentColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.location_on,
                    color: DashboardView.accentColor,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'লালবাগ কেল্লা',
                        style: GoogleFonts.hindSiliguri(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'আপনার থেকে ৮০০ মি. দূরত্বে অবস্থিত',
                        style: GoogleFonts.hindSiliguri(
                          color: Colors.white60,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.arrow_circle_right, color: DashboardView.accentColor, size: 36),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// Explore Map Painter for Mock Map Layout
class ExploreMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPaint = Paint()..color = const Color(0xFF0A140A);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), backgroundPaint);

    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 24
      ..strokeCap = StrokeCap.round;

    final roadBorderPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.02)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 28
      ..strokeCap = StrokeCap.round;

    // Draw main roads
    final road1 = Path();
    road1.moveTo(0, size.height * 0.4);
    road1.lineTo(size.width * 0.4, size.height * 0.4);
    road1.quadraticBezierTo(size.width * 0.7, size.height * 0.4, size.width * 0.7, size.height * 0.8);
    road1.lineTo(size.width, size.height * 0.8);

    final road2 = Path();
    road2.moveTo(size.width * 0.3, 0);
    road2.lineTo(size.width * 0.3, size.height);

    canvas.drawPath(road1, roadBorderPaint);
    canvas.drawPath(road1, roadPaint);

    canvas.drawPath(road2, roadBorderPaint);
    canvas.drawPath(road2, roadPaint);

    // Draw landmark pins
    final pinPaint = Paint()..color = DashboardView.accentColor;
    final pinShadowPaint = Paint()..color = DashboardView.accentColor.withValues(alpha: 0.3);

    // Pin 1 (Lalbagh Fort)
    final pin1 = Offset(size.width * 0.3, size.height * 0.4);
    canvas.drawCircle(pin1, 16, pinShadowPaint);
    canvas.drawCircle(pin1, 8, pinPaint);

    // Pin 2 (Nearby site)
    final pin2 = Offset(size.width * 0.7, size.height * 0.6);
    canvas.drawCircle(pin2, 12, pinShadowPaint);
    canvas.drawCircle(pin2, 6, pinPaint);

    // Draw User Location dot
    final userPaint = Paint()..color = const Color(0xFFE67E22);
    final userShadowPaint = Paint()..color = const Color(0xFFE67E22).withValues(alpha: 0.25);
    final userLoc = Offset(size.width * 0.3, size.height * 0.65);
    canvas.drawCircle(userLoc, 20, userShadowPaint);
    canvas.drawCircle(userLoc, 8, userPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// --- SAVED TAB ---
class SavedTab extends StatelessWidget {
  const SavedTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> savedPlaces = [
      {
        'title': 'আতিয়া মসজিদ',
        'subtitle': 'টাঙ্গাইল • ১৬০৯ খ্রি.',
        'image': 'yes',
      },
      {
        'title': 'লালবাগ কেল্লা',
        'subtitle': 'ঢাকা • ১৬৭৮ খ্রি.',
        'image': 'no',
      },
      {
        'title': 'সোমপুর মহাবিহার',
        'subtitle': 'নওগাঁ • ৮ম শতক',
        'image': 'no',
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'সংরক্ষিত স্থানসমূহ',
            style: GoogleFonts.hindSiliguri(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'আপনার বুকমার্ক করা ঐতিহাসিক নিদর্শনসমূহ',
            style: GoogleFonts.hindSiliguri(
              color: Colors.white60,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              itemCount: savedPlaces.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final place = savedPlaces[index];
                final hasImage = place['image'] == 'yes';

                return Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: DashboardView.cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    children: [
                      // Place Image/Thumbnail
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          image: hasImage
                              ? const DecorationImage(
                                  image: AssetImage(AppImages.atiyaMosque),
                                  fit: BoxFit.cover,
                                )
                              : null,
                          gradient: !hasImage
                              ? const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF274D27),
                                    Color(0xFF142914),
                                  ],
                                )
                              : null,
                        ),
                        child: !hasImage
                            ? const Icon(Icons.account_balance, color: DashboardView.accentColor, size: 36)
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              place['title']!,
                              style: GoogleFonts.hindSiliguri(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              place['subtitle']!,
                              style: GoogleFonts.hindSiliguri(
                                color: Colors.white60,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.headphones_rounded, size: 14, color: DashboardView.accentColor),
                                const SizedBox(width: 4),
                                Text(
                                  'অডিও গাইড উপলব্ধ',
                                  style: GoogleFonts.hindSiliguri(
                                    color: DashboardView.accentColor,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --- PROFILE TAB ---
class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  bool gpsHighAccuracy = true;
  bool autoPlayAudio = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 10),
          // Profile Avatar
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: DashboardView.accentColor, width: 3),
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
                  color: DashboardView.accentColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, color: Colors.black, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // User Details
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
              color: DashboardView.accentColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          // Level progress bar
          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: SizedBox(
                  width: 200,
                  height: 6,
                  child: LinearProgressIndicator(
                    value: 0.65,
                    backgroundColor: Colors.white10,
                    valueColor: const AlwaysStoppedAnimation<Color>(DashboardView.accentColor),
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
          // Statistics Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem('স্থান দর্শন', '১৪টি'),
              _buildStatItem('অডিও শ্রবণ', '৯টি'),
              _buildStatItem('অর্জনসমূহ', '৫টি'),
            ],
          ),
          const SizedBox(height: 32),
          // Settings Container
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: DashboardView.cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              children: [
                _buildSettingToggle(
                  Icons.gps_fixed,
                  'উচ্চ নির্ভুলতা জিপিএস',
                  gpsHighAccuracy,
                  (val) => setState(() => gpsHighAccuracy = val),
                ),
                const Divider(color: Colors.white10, height: 1),
                _buildSettingToggle(
                  Icons.play_circle_fill,
                  'স্বয়ংক্রিয় অডিও চালু',
                  autoPlayAudio,
                  (val) => setState(() => autoPlayAudio = val),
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
        color: DashboardView.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              color: DashboardView.accentColor,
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

  Widget _buildSettingToggle(IconData icon, String title, bool val, Function(bool) onChanged) {
    return SwitchListTile(
      value: val,
      onChanged: onChanged,
      activeThumbColor: DashboardView.accentColor,
      activeTrackColor: DashboardView.accentColor.withValues(alpha: 0.3),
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
