import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  static const Color backgroundColor = Color(0xFF0D1B0D);
  static const Color accentColor = Color(0xFF2ECC71);
  static const Color cardColor = Color(0xFF1E351E);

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
              child: Image.asset(
                'assets/images/onboarding/onboarding_1.png',
                fit: BoxFit.cover,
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
                  'শহরের পথে পথে ঘুরে বেড়ান আর \'চলতি পথে\' আপনাকে শোনাবে চোখের আড়ালে লুকিয়ে থাকা সব গল্প। আপনার ভ্রমণের সাথে সাথেই স্বয়ংক্রিয়ভাবে অডিও গল্পগুলো বেজে উঠবে।',
                  style: GoogleFonts.hindSiliguri(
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
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                'assets/images/onboarding/onboarding_2.png',
                height: 225,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'আপনার চারপাশের',
              style: GoogleFonts.hindSiliguri(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            Text(
              'ইতিহাস জানুন',
              style: GoogleFonts.hindSiliguri(
                color: accentColor,
                fontSize: 28,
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
            const SizedBox(height: 12),
            // Feature Cards
            _buildFeatureCard(
              Icons.location_on,
              'রিয়েল-টাইম সন্ধান',
              'ঐতিহাসিক স্থানের কাছাকাছি গেলেই পাবেন স্বয়ংক্রিয় নোটিফিকেশন।',
            ),
            const SizedBox(height: 8),
            _buildFeatureCard(
              Icons.headphones,
              'অডিও গাইড',
              'হাঁটার সময় শুনুন সেই স্থানের ইমার্সিভ অডিও গল্প।',
            ),
            const SizedBox(height: 8),
            _buildFeatureCard(
              Icons.compare,
              'অতীত ও বর্তমান',
              "'অতীত বনাম বর্তমান' ফিচারের মাধ্যমে সময়ের পরিবর্তন দেখুন।",
            ),
            const SizedBox(height: 30),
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
          // Location Image/Illustration
          _buildLocationIllustration(),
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
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(height: 12),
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

  Widget _buildLocationIllustration() {
    return Container(
      width: 240,
      height: 240,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: 0.03),
            blurRadius: 16,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Map Grid Background
            CustomPaint(size: const Size(240, 240), painter: MapGridPainter()),
            // Concentric Radar Rings representing GPS search
            ...List.generate(3, (index) {
              return Container(
                width: 80.0 + (index * 50.0),
                height: 80.0 + (index * 50.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.08 - (index * 0.02)),
                    width: 1.5,
                  ),
                ),
              );
            }),
            // Stylized Path/Dotted Routes
            Positioned.fill(
              child: CustomPaint(painter: _LocationPathPainter(accentColor)),
            ),
            // Historical Place silhouette/icon in the center
            Positioned(
              bottom: 45,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Stylized historical building/mosque/temple icon
                  Icon(
                    Icons
                        .account_balance, // Classical temple/heritage structure
                    size: 72,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 80,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: const BorderRadius.all(
                        Radius.elliptical(40, 4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Floating Location Marker above the building
            Positioned(
              top: 45,
              child: _FloatingLocationMarker(accentColor: accentColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(12),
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
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.hindSiliguri(
                    color: Colors.white60,
                    fontSize: 12,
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

class _LocationPathPainter extends CustomPainter {
  final Color color;
  _LocationPathPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.15, size.height * 0.8)
      ..quadraticBezierTo(
        size.width * 0.1,
        size.height * 0.5,
        size.width * 0.4,
        size.height * 0.45,
      )
      ..quadraticBezierTo(
        size.width * 0.7,
        size.height * 0.4,
        size.width * 0.5,
        size.height * 0.25,
      );

    // Draw dashed path
    const dashWidth = 6.0;
    const dashSpace = 4.0;
    double distance = 0.0;
    for (final pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        final double length = dashWidth;
        canvas.drawPath(
          pathMetric.extractPath(distance, distance + length),
          paint,
        );
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FloatingLocationMarker extends StatefulWidget {
  final Color accentColor;
  const _FloatingLocationMarker({required this.accentColor});

  @override
  State<_FloatingLocationMarker> createState() =>
      _FloatingLocationMarkerState();
}

class _FloatingLocationMarkerState extends State<_FloatingLocationMarker>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(
      begin: 0,
      end: -12,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: widget.accentColor.withValues(alpha: 0.4),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.location_on,
                  color: widget.accentColor,
                  size: 44,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
