import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/values/app_images.dart';
import '../controllers/saved_controller.dart';

class SavedView extends GetView<SavedController> {
  const SavedView({super.key});

  static const Color accentColor = Color(0xFF2ECC71);
  static const Color cardColor = Color(0xFF1E351E);

  @override
  Widget build(BuildContext context) {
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
              itemCount: controller.savedPlaces.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final place = controller.savedPlaces[index];
                final hasImage = place['image'] == 'yes';

                return Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    children: [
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
                            ? const Icon(Icons.account_balance, color: accentColor, size: 36)
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              place['title'] ?? '',
                              style: GoogleFonts.hindSiliguri(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              place['subtitle'] ?? '',
                              style: GoogleFonts.hindSiliguri(
                                color: Colors.white60,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.headphones_rounded, size: 14, color: accentColor),
                                const SizedBox(width: 4),
                                Text(
                                  'অডিও গাইড উপলব্ধ',
                                  style: GoogleFonts.hindSiliguri(
                                    color: accentColor,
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
