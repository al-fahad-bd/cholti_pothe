import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  static const Color backgroundColor = Color(0xFF1B1210);
  static const Color accentColor = Color(0xFFD4874A);
  static const Color cardColor = Color(0xFF2A2220);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar with indicators and skip button
            _buildTopBar(),
            // Page Content
            Expanded(
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                children: [
                  _buildPage1(context),
                  _buildPage2(context),
                  _buildPage3(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Page Indicators
          Obx(
            () => Row(
              children: List.generate(
                controller.totalPages,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(right: 8),
                  height: 8,
                  width: controller.currentPage.value == index ? 32 : 8,
                  decoration: BoxDecoration(
                    color: controller.currentPage.value == index
                        ? accentColor
                        : Colors.white24,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          // Skip button
          TextButton(
            onPressed: controller.skip,
            child: Text(
              'এড়িয়ে যান',
              style: GoogleFonts.hindSiliguri(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Page 1: History Discovery
  Widget _buildPage1(BuildContext context) {
    return Column(
      children: [
        // Illustration
        Expanded(
          flex: 5,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: cardColor,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Placeholder illustration - walking in city
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          accentColor.withValues(alpha: 0.3),
                          backgroundColor,
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: Icon(
                      Icons.directions_walk,
                      size: 120,
                      color: accentColor.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Content
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                Text(
                  'ইতিহাস এখন আপনার সাথে',
                  style: GoogleFonts.hindSiliguri(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Walk through the city and let Cholti Pothe tell you the stories hidden in plain sight. Audio stories trigger automatically as you explore.',
                  style: GoogleFonts.poppins(
                    color: Colors.white60,
                    fontSize: 14,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                // Page indicators (centered below text)
                _buildPrimaryButton('শুরু করুন', controller.nextPage),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Page 2: Features Overview
  Widget _buildPage2(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'আপনার চারপাশের',
              style: GoogleFonts.hindSiliguri(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            Text(
              'ইতিহাস জানুন',
              style: GoogleFonts.hindSiliguri(
                color: accentColor,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'চলতি পথে অ্যাপের সেরা ফিচারগুলো আপনার ভ্রমণকে করবে আরও রোমাঞ্চকর।',
              style: GoogleFonts.hindSiliguri(
                color: Colors.white60,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 32),
            // Feature Cards
            _buildFeatureCard(
              Icons.location_on,
              'রিয়েল-টাইম সন্ধান',
              'ঐতিহাসিক স্থানের কাছাকাছি গেলেই পাবেন স্বয়ংক্রিয় নোটিফিকেশন।',
            ),
            const SizedBox(height: 16),
            _buildFeatureCard(
              Icons.headphones,
              'অডিও গাইড',
              'হাঁটার সময় শুনুন সেই স্থানের ইমার্সিভ অডিও গল্প।',
            ),
            const SizedBox(height: 16),
            _buildFeatureCard(
              Icons.compare,
              'অতীত ও বর্তমান',
              "'অতীত বনাম বর্তমান' ফিচারের মাধ্যমে সময়ের পরিবর্তন দেখুন।",
            ),
            const SizedBox(height: 32),
            _buildPrimaryButton('পরবর্তী', controller.nextPage),
          ],
        ),
      ),
    );
  }

  // Page 3: Location Permission
  Widget _buildPage3(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Location Icon with Map Background
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white12),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Map grid pattern
                CustomPaint(
                  size: const Size(240, 240),
                  painter: MapGridPainter(),
                ),
                // Location pin
                Icon(Icons.location_on, size: 80, color: accentColor),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // App badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.explore,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'CHOLTI POTHE',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          // Title
          Text(
            'আপনার অবস্থান জানাও জরুরি',
            style: GoogleFonts.hindSiliguri(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            "'চলতি পথে' অ্যাপটি কাজ করার জন্য আপনার জিপিএস অ্যাক্সেস প্রয়োজন। এটি ছাড়া আমরা আপনাকে কাছের ঐতিহাসিক স্থানগুলোর গল্প শোনাতে পারবো না।",
            style: GoogleFonts.hindSiliguri(
              color: Colors.white60,
              fontSize: 14,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const Spacer(),
          // Location button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: controller.requestLocationAndProceed,
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.navigation, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'লোকেশন চালু করুন',
                    style: GoogleFonts.hindSiliguri(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Skip location
          TextButton(
            onPressed: controller.skipLocation,
            child: Text(
              'এখন না',
              style: GoogleFonts.hindSiliguri(
                color: Colors.white60,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'WE RESPECT YOUR PRIVACY',
            style: GoogleFonts.poppins(
              color: Colors.white24,
              fontSize: 10,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accentColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.hindSiliguri(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.hindSiliguri(
                    color: Colors.white60,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: GoogleFonts.hindSiliguri(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward, size: 20),
          ],
        ),
      ),
    );
  }
}

// Custom painter for map grid
class MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..strokeWidth = 1;

    // Draw vertical lines
    for (var i = 0; i < 5; i++) {
      final x = size.width * (i / 4);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Draw horizontal lines
    for (var i = 0; i < 5; i++) {
      final y = size.height * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
