import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';

import '../controllers/explore_controller.dart';

class ExploreView extends GetView<ExploreController> {
  const ExploreView({super.key});

  static const Color accentColor = Color(0xFF2ECC71);
  static const Color cardColor = Color(0xFF1E351E);

  static const LatLng _dhakaCenter = LatLng(23.8103, 90.4125);
  static const LatLng _lalbaghFort = LatLng(23.7189, 90.3889);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Obx(
          () => FlutterMap(
            mapController: controller.mapController,
            options: const MapOptions(
              initialCenter: _dhakaCenter,
              initialZoom: 14.8,
              minZoom: 3,
              maxZoom: 19,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.cholti_pothe',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: _lalbaghFort,
                    width: 60,
                    height: 60,
                    child: const Icon(
                      Icons.location_on,
                      color: accentColor,
                      size: 44,
                    ),
                  ),
                  if (controller.userLocation.value != null)
                    Marker(
                      point: controller.userLocation.value!,
                      width: 46,
                      height: 46,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF2D9CDB).withValues(alpha: 0.25),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.my_location,
                            color: Color(0xFF2D9CDB),
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          top: 20,
          left: 20,
          right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: cardColor.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white10),
                ),
                child: TextField(
                  onChanged: controller.onSearchChanged,
                  style: GoogleFonts.hindSiliguri(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'ঐতিহাসিক স্থান খুঁজুন...',
                    hintStyle: GoogleFonts.hindSiliguri(color: Colors.white38),
                    icon: const Icon(Icons.search, color: accentColor),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D1B0D).withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: accentColor.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: accentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'রিয়েল ম্যাপ চালু আছে',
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
        Positioned(
          right: 20,
          bottom: 130,
          child: Obx(
            () => FloatingActionButton(
              heroTag: 'my-location-fab',
              onPressed: controller.recenterToUserLocation,
              backgroundColor: cardColor.withValues(alpha: 0.95),
              foregroundColor: accentColor,
              child: controller.isLocating.value
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.2, color: accentColor),
                    )
                  : const Icon(Icons.my_location_rounded),
            ),
          ),
        ),
        Positioned(
          bottom: 20,
          left: 20,
          right: 20,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardColor.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.location_on,
                    color: accentColor,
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
                  icon: const Icon(
                    Icons.arrow_circle_right,
                    color: accentColor,
                    size: 36,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
