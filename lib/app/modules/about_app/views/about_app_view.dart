import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/about_app_controller.dart';

class AboutAppView extends GetView<AboutAppController> {
  const AboutAppView({super.key});

  static const Color _bg = Color(0xFF0D1B0D);
  static const Color _accent = Color(0xFF2ECC71);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'অ্যাপটি সম্পর্কে',
          style: GoogleFonts.hindSiliguri(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeroCard(),
            const SizedBox(height: 16),
            _SectionCard(
              icon: Icons.explore_rounded,
              title: 'চলতি পথে কী করে?',
              imagePath: 'assets/images/about/about_what_it_does.png',
              points: const [
                'আপনি যেখানে হাঁটছেন, তার কাছাকাছি ঐতিহাসিক জায়গা খুঁজে দেয়।',
                'ম্যাপে লোকেশন দেখায় এবং জায়গার গল্প সংক্ষেপে তুলে ধরে।',
                'আপনার ভ্রমণকে তথ্যসমৃদ্ধ ও স্মরণীয় করে তোলে।',
              ],
            ),
            const SizedBox(height: 12),
            _DemoCard(),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.route_rounded,
              title: 'কীভাবে ব্যবহার করবেন?',
              imagePath: 'assets/images/about/about_how_it_works.png',
              points: const [
                'লোকেশন পারমিশন দিন।',
                'ম্যাপ খুলে আশেপাশের ঐতিহাসিক স্পট দেখুন।',
                'একটি স্থান বেছে নিয়ে তথ্য, দূরত্ব ও দিকনির্দেশনা পান।',
                'পছন্দের জায়গাগুলো সেভ করে পরে দেখতে পারেন।',
              ],
            ),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.star_rounded,
              title: 'বিশেষ ফিচার',
              imagePath: 'assets/images/about/about_features.png',
              points: const [
                'রিয়েল-টাইম ম্যাপ এক্সপেরিয়েন্স',
                'লোকেশন-ভিত্তিক কনটেন্ট সাজেশন',
                'বাংলা-প্রথম ডিজাইন ও সহজ নেভিগেশন',
                'দ্রুত অ্যাক্সেসের জন্য পরিষ্কার UI',
              ],
            ),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.shield_rounded,
              title: 'প্রাইভেসি ও পারমিশন',
              imagePath: 'assets/images/about/about_privacy.png',
              points: const [
                'আপনার লোকেশন শুধুমাত্র কাছাকাছি স্থান দেখাতে ব্যবহৃত হয়।',
                'অপ্রয়োজনীয় ডেটা সংগ্রহ করা হয় না।',
                'আপনি চাইলে যেকোনো সময় সেটিংস থেকে পারমিশন বদলাতে পারেন।',
              ],
            ),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.help_outline_rounded,
              title: 'দ্রুত প্রশ্নোত্তর',
              customGraphic: const _FaqGraphic(),
              points: const [
                'ইন্টারনেট ছাড়া কি কাজ করবে? কিছু ফিচার সীমিত হতে পারে।',
                'সব জায়গার তথ্য কি পাওয়া যাবে? ধীরে ধীরে আরও কনটেন্ট যুক্ত হচ্ছে।',
                'ভুল তথ্য দেখলে কী করব? ভবিষ্যতে রিপোর্ট ফিচার যুক্ত হবে।',
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: controller.startJourney,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  'চলুন শুরু করি',
                  style: GoogleFonts.hindSiliguri(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF244524), Color(0xFF142814)],
        ),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/about/about_hero.png',
              height: 330,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF2ECC71).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              'DISCOVER HERITAGE',
              style: GoogleFonts.poppins(
                color: const Color(0xFF2ECC71),
                fontWeight: FontWeight.w600,
                fontSize: 11,
                letterSpacing: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'ইতিহাসকে দেখুন\nআপনার চলার পথে',
            style: GoogleFonts.hindSiliguri(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'চলতি পথে আপনাকে কাছের ঐতিহাসিক স্থান দেখায়, গল্প বলে, আর প্রতিদিনের পথচলাকে করে তোলে আরও অর্থবহ।',
            style: GoogleFonts.hindSiliguri(
              color: Colors.white70,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.points,
    this.imagePath,
    this.customGraphic,
  });

  final IconData icon;
  final String title;
  final List<String> points;
  final String? imagePath;
  final Widget? customGraphic;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2F1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF2ECC71).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: const Color(0xFF2ECC71), size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.hindSiliguri(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (customGraphic != null) ...[
            const SizedBox(height: 12),
            customGraphic!,
          ] else if (imagePath != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath!,
                height: 330,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ],
          const SizedBox(height: 12),
          ...points.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 7),
                    child: Icon(
                      Icons.circle,
                      size: 6,
                      color: Color(0xFF2ECC71),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      point,
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoCard extends StatelessWidget {
  const _DemoCard();

  void _showWalkthrough(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Walkthrough',
      barrierColor: Colors.black87,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return const _AppWalkthroughPlayer();
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: anim1, curve: Curves.easeOutBack),
          child: FadeTransition(opacity: anim1, child: child),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 310,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF2ECC71).withValues(alpha: 0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2ECC71).withValues(alpha: 0.15),
            blurRadius: 20,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            // Background Image covering entire card
            Positioned.fill(
              child: Image.asset(
                'assets/images/about/about_demo.png',
                fit: BoxFit.cover,
              ),
            ),
            // Gradient Overlay
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.4),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.7),
                    ],
                  ),
                ),
              ),
            ),
            // Floating Video Tag (Top-Left)
            Positioned(
              left: 0,
              top: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(16),
                  ),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                    right: BorderSide(
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.play_circle_fill_rounded,
                      color: Color(0xFF2ECC71),
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'ফিচার ডেমো',
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Floating Live/Interactive Pulse Tag (Top-Right)
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE74C3C),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFE74C3C).withValues(alpha: 0.5),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'ইন্টারেক্টিভ',
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Play Button with pulsing glow effect
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                  child: Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2ECC71).withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF2ECC71).withValues(alpha: 0.4),
                        width: 1.5,
                      ),
                    ),
                    child: Center(
                      child: Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withValues(alpha: 0.1),
                              blurRadius: 20,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.black,
                          size: 38,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Glassmorphic Player Control Bar (Bottom)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(22),
                  bottomRight: Radius.circular(22),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                    color: Colors.black.withValues(alpha: 0.65),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'চলতি পথে - দ্রুত ডেমো দেখুন',
                                style: GoogleFonts.hindSiliguri(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  width: 0.5,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.timer_outlined,
                                    color: Colors.white70,
                                    size: 11,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '২৫ সে.',
                                    style: GoogleFonts.hindSiliguri(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'এখানে ক্লিক করে ২০-৩০ সেকেন্ডের অ্যাপ walkthrough এনিমেশনটি দেখুন।',
                          style: GoogleFonts.hindSiliguri(
                            color: Colors.white.withValues(alpha: 0.75),
                            fontSize: 12,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Interactive Video Progress Bar (Very Bottom edge)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                height: 3.5,
                color: Colors.white.withValues(alpha: 0.15),
                child: Row(
                  children: [
                    Expanded(
                      flex: 35,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color(0xFF2ECC71),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFF2ECC71),
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Expanded(flex: 65, child: SizedBox()),
                  ],
                ),
              ),
            ),
            // Inkwell covering entire card area to make it fully clickable
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _showWalkthrough(context),
                  splashColor: const Color(0xFF2ECC71).withValues(alpha: 0.15),
                  highlightColor: Colors.transparent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FaqGraphic extends StatelessWidget {
  const _FaqGraphic();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 330,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0F2E1E), // Deep emerald
            Color(0xFF1B3D2B), // Forest green
            Color(0xFF2B2215), // Deep gold/amber tone
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            // Floating background glow 1
            Positioned(
              top: -40,
              right: -40,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF2ECC71).withValues(alpha: 0.15),
                ),
              ),
            ),
            // Floating background glow 2
            Positioned(
              bottom: -50,
              left: -30,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFF39C12).withValues(alpha: 0.08),
                ),
              ),
            ),
            // Abstract geometric grid pattern
            Positioned.fill(
              child: Opacity(
                opacity: 0.04,
                child: CustomPaint(painter: _GridPainter()),
              ),
            ),
            // Centered glassmorphic card with question mark
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Outer glass container
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.07),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.15),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF2ECC71).withValues(alpha: 0.2),
                          blurRadius: 30,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2ECC71).withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.help_outline_rounded,
                          size: 52,
                          color: Color(0xFF2ECC71),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Glowing Title Text
                  Text(
                    'Frequently Asked Questions',
                    style: GoogleFonts.poppins(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'জিজ্ঞাসা ও সমাধান',
                    style: GoogleFonts.hindSiliguri(
                      color: const Color(0xFF2ECC71),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            // Small floating particles
            ...List.generate(4, (index) {
              final positions = [
                const Offset(40, 60),
                const Offset(280, 80),
                const Offset(60, 240),
                const Offset(290, 220),
              ];
              final sizes = [8.0, 12.0, 10.0, 6.0];
              final colors = [
                const Color(0xFF2ECC71),
                const Color(0xFFF39C12),
                const Color(0xFF2ECC71),
                Colors.white,
              ];

              return Positioned(
                left: positions[index].dx,
                top: positions[index].dy,
                child: Container(
                  width: sizes[index],
                  height: sizes[index],
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors[index].withValues(alpha: 0.3),
                    boxShadow: [
                      BoxShadow(
                        color: colors[index].withValues(alpha: 0.5),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// A simple grid painter for background detail
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.0;

    const spacing = 30.0;
    for (double i = 0; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += spacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StepData {
  final String title;
  final String description;
  final String engTitle;
  final IconData icon;

  const _StepData({
    required this.title,
    required this.description,
    required this.engTitle,
    required this.icon,
  });
}

const _steps = [
  _StepData(
    title: 'কাছাকাছি ঐতিহাসিক স্থান সন্ধান',
    engTitle: 'REAL-TIME TRACKING',
    description:
        'চলতি পথে আপনার লোকেশন ট্র্যাক করে কাছাকাছি অবস্থিত সকল ঐতিহাসিক ও ঐতিহ্যবাহী জায়গা চিহ্নিত করে।',
    icon: Icons.location_searching_rounded,
  ),
  _StepData(
    title: 'ঐতিহাসিক স্পট ও ম্যাপ পিন',
    engTitle: 'PIN DROPPING',
    description:
        'আশেপাশের জায়গাগুলোতে সুন্দর ম্যাপ মার্কার বসে। লালবাগ কেল্লা বা আহসান মঞ্জিল এর মতো স্পটগুলো ভেসে ওঠে।',
    icon: Icons.location_on_rounded,
  ),
  _StepData(
    title: 'বিস্তারিত গল্প ও ইতিহাস দর্শন',
    engTitle: 'DETAILED STORY',
    description:
        'মার্কারে ট্যাপ করলে সেই স্থানের নাম, ছবি, দূরত্ব এবং তার পেছনের রোমাঞ্চকর ইতিহাস ও গল্প সংক্ষেপে দেখানো হয়।',
    icon: Icons.chrome_reader_mode_rounded,
  ),
  _StepData(
    title: 'ভবিষ্যতের জন্য স্থান সেভ করুন',
    engTitle: 'BOOKMARK PLACES',
    description:
        'পছন্দের জায়গাগুলো বুকমার্ক বা সেভ করে রাখুন, যাতে পরবর্তীতে যেকোনো সময় সহজেই সেগুলো খুঁজে পেতে পারেন।',
    icon: Icons.bookmark_added_rounded,
  ),
  _StepData(
    title: 'দিকনির্দেশনা ও রুট ম্যাপ',
    engTitle: 'GET DIRECTIONS',
    description:
        'আপনার বর্তমান স্থান থেকে নির্বাচিত দর্শনীয় স্থানে যাওয়ার জন্য সরাসরি দিকনির্দেশনা ও রুট ম্যাপ তৈরি করে দেয়।',
    icon: Icons.directions_walk_rounded,
  ),
];

class _AppWalkthroughPlayer extends StatefulWidget {
  const _AppWalkthroughPlayer();

  @override
  State<_AppWalkthroughPlayer> createState() => _AppWalkthroughPlayerState();
}

class _AppWalkthroughPlayerState extends State<_AppWalkthroughPlayer> {
  int _currentStep = 0;
  double _progress = 0.0;
  bool _isPlaying = true;
  Timer? _timer;

  static const int _ticksPerStep = 100;
  int _currentTick = 0;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (_isPlaying) {
        setState(() {
          _currentTick++;
          _progress = _currentTick / _ticksPerStep;
          if (_currentTick >= _ticksPerStep) {
            _currentTick = 0;
            _progress = 0.0;
            _currentStep = (_currentStep + 1) % _steps.length;
          }
        });
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }

  void _nextStep() {
    setState(() {
      _currentTick = 0;
      _progress = 0.0;
      _currentStep = (_currentStep + 1) % _steps.length;
    });
  }

  void _prevStep() {
    setState(() {
      _currentTick = 0;
      _progress = 0.0;
      _currentStep = (_currentStep - 1 + _steps.length) % _steps.length;
    });
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    final stepData = _steps[_currentStep];
    final bool showSearchRadar = _currentStep == 0 || _currentStep == 1;
    final bool showMarkers = _currentStep >= 1;
    final bool highlightMarker = _currentStep >= 2;
    final bool showDetailCard = _currentStep >= 2;
    final bool isBookmarked = _currentStep >= 3;
    final bool showRoute = _currentStep >= 4;
    final double routeProgress = _currentStep == 4
        ? _progress
        : (showRoute ? 1.0 : 0.0);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: 340,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF0D1B0D),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xFF2ECC71).withValues(alpha: 0.3),
              width: 1.5,
            ),
            boxShadow: const [
              BoxShadow(color: Colors.black, blurRadius: 40, spreadRadius: 10),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ফিচার ডেমো',
                    style: GoogleFonts.hindSiliguri(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Colors.white60,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Column(
                    key: ValueKey<int>(_currentStep),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ধাপ ${_currentStep + 1}: ${stepData.title}',
                        style: GoogleFonts.hindSiliguri(
                          color: const Color(0xFF2ECC71),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stepData.description,
                        style: GoogleFonts.hindSiliguri(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: 260,
                height: 380,
                decoration: BoxDecoration(
                  color: const Color(0xFF142814),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: Colors.white24, width: 6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(26),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _MapPainter(
                            routeProgress: routeProgress,
                            showRoute: showRoute,
                          ),
                        ),
                      ),
                      if (showSearchRadar)
                        const Positioned(
                          left: 100 - 60,
                          top: 200 - 60,
                          child: _RadarRipple(),
                        ),
                      Positioned(
                        left: 100 - 10,
                        top: 200 - 10,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFF2ECC71,
                                ).withValues(alpha: 0.5),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                color: Color(0xFF2ECC71),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      ),
                      _BouncingMarker(
                        title: 'লালবাগ কেল্লা',
                        position: const Offset(200, 90),
                        visible: showMarkers,
                        highlighted: highlightMarker,
                      ),
                      _BouncingMarker(
                        title: 'আহসান মঞ্জিল',
                        position: const Offset(60, 60),
                        visible: showMarkers,
                        highlighted: false,
                      ),
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeOutCubic,
                        left: 12,
                        right: 12,
                        bottom: showDetailCard ? 12 : -120,
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0D1B0D),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.4),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A2F1A),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.account_balance_rounded,
                                  color: Color(0xFF2ECC71),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'লালবাগ কেল্লা',
                                      style: GoogleFonts.hindSiliguri(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'দূরত্ব: ৪৫০ মি • ১০ মিনিট হাঁটা',
                                      style: GoogleFonts.hindSiliguri(
                                        color: Colors.white60,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              AnimatedScale(
                                duration: const Duration(milliseconds: 300),
                                scale: isBookmarked ? 1.1 : 1.0,
                                child: Icon(
                                  isBookmarked
                                      ? Icons.bookmark_rounded
                                      : Icons.bookmark_outline_rounded,
                                  color: isBookmarked
                                      ? const Color(0xFFF1C40F)
                                      : Colors.white38,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 10,
                        left: 12,
                        right: 12,
                        child: Row(
                          children: List.generate(_steps.length, (idx) {
                            double fill = 0.0;
                            if (idx < _currentStep) {
                              fill = 1.0;
                            } else if (idx == _currentStep) {
                              fill = _progress;
                            }
                            return Expanded(
                              child: Container(
                                height: 3,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white10,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: fill,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF2ECC71),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.skip_previous_rounded,
                      color: _currentStep == 0 ? Colors.white38 : Colors.white,
                      size: 28,
                    ),
                    onPressed: _currentStep == 0 ? null : _prevStep,
                  ),
                  const SizedBox(width: 12),
                  CircleAvatar(
                    backgroundColor: const Color(0xFF2ECC71),
                    radius: 24,
                    child: IconButton(
                      icon: Icon(
                        _isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: Colors.black,
                        size: 26,
                      ),
                      onPressed: _togglePlay,
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    icon: const Icon(
                      Icons.skip_next_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                    onPressed: _nextStep,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RadarRipple extends StatefulWidget {
  const _RadarRipple();

  @override
  State<_RadarRipple> createState() => _RadarRippleState();
}

class _RadarRippleState extends State<_RadarRipple>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double r1 = _controller.value;
        final double r2 = (r1 + 0.5) % 1.0;
        return SizedBox(
          width: 120,
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                opacity: (1.0 - r1) * 0.4,
                child: Container(
                  width: r1 * 120,
                  height: r1 * 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF2ECC71),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              Opacity(
                opacity: (1.0 - r2) * 0.4,
                child: Container(
                  width: r2 * 120,
                  height: r2 * 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF2ECC71),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BouncingMarker extends StatefulWidget {
  final String title;
  final Offset position;
  final bool visible;
  final bool highlighted;

  const _BouncingMarker({
    required this.title,
    required this.position,
    required this.visible,
    required this.highlighted,
  });

  @override
  State<_BouncingMarker> createState() => _BouncingMarkerState();
}

class _BouncingMarkerState extends State<_BouncingMarker>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    if (widget.visible) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(covariant _BouncingMarker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.visible && !oldWidget.visible) {
      _controller.forward(from: 0.0);
    } else if (!widget.visible && oldWidget.visible) {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double scale = CurvedAnimation(
          parent: _controller,
          curve: Curves.elasticOut,
        ).value;

        return Positioned(
          left: widget.position.dx - 20,
          top: widget.position.dy - 35,
          child: Opacity(
            opacity: _controller.value.clamp(0.0, 1.0),
            child: Transform.scale(
              scale: scale,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: const Color(0xFF2ECC71),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      widget.title,
                      style: GoogleFonts.hindSiliguri(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      if (widget.highlighted)
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(
                              0xFF2ECC71,
                            ).withValues(alpha: 0.2),
                            border: Border.all(
                              color: const Color(
                                0xFF2ECC71,
                              ).withValues(alpha: 0.5),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFF2ECC71,
                                ).withValues(alpha: 0.3),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      const Icon(
                        Icons.location_on_rounded,
                        color: Color(0xFF2ECC71),
                        size: 24,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MapPainter extends CustomPainter {
  final double routeProgress;
  final bool showRoute;

  _MapPainter({required this.routeProgress, required this.showRoute});

  @override
  void paint(Canvas canvas, Size size) {
    final paintRoad = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(const Offset(40, 200), const Offset(240, 200), paintRoad);
    canvas.drawLine(const Offset(100, 40), const Offset(100, 300), paintRoad);
    canvas.drawLine(const Offset(200, 40), const Offset(200, 300), paintRoad);

    if (showRoute) {
      final routePaint = Paint()
        ..color = const Color(0xFF2ECC71)
        ..strokeWidth = 4.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      final path = Path();
      path.moveTo(100, 200);
      path.lineTo(100, 90);
      path.lineTo(200, 90);

      final p = _createAnimatedPath(path, routeProgress);
      canvas.drawPath(p, routePaint);

      final dotPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;

      for (final PathMetric metric in path.computeMetrics()) {
        final double limit = metric.length * routeProgress;
        if (limit > 0) {
          final tangent = metric.getTangentForOffset(limit);
          if (tangent != null) {
            canvas.drawCircle(tangent.position, 6.0, routePaint);
            canvas.drawCircle(tangent.position, 3.0, dotPaint);
          }
        }
      }
    }
  }

  Path _createAnimatedPath(Path source, double progress) {
    final Path dest = Path();
    for (final PathMetric metric in source.computeMetrics()) {
      final double limit = metric.length * progress;
      dest.addPath(metric.extractPath(0.0, limit), Offset.zero);
    }
    return dest;
  }

  @override
  bool shouldRepaint(covariant _MapPainter oldDelegate) =>
      oldDelegate.routeProgress != routeProgress ||
      oldDelegate.showRoute != showRoute;
}
