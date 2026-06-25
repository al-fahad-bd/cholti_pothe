import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile_model.dart';
import 'firebase_auth_service.dart';

class UserProfileService extends GetxService {
  static UserProfileService get to => Get.find();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _profileCacheKey = 'user_profile_cache';
  static const String _collection = 'users';

  final Rx<UserProfile?> profile = Rx<UserProfile?>(null);
  final RxBool isLoading = false.obs;

  bool get isProfileComplete =>
      profile.value != null && (profile.value!.isComplete);

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  /// Loads profile from local cache first, then syncs with Firestore
  Future<void> loadProfile() async {
    isLoading.value = true;
    try {
      // Load from local cache first (fast)
      final cached = await _loadFromCache();
      if (cached != null) {
        profile.value = cached;
      }

      // Sync from Firestore in background
      final uid = await FirebaseAuthService.to.getUid();
      if (uid == null) return;

      final doc = await _firestore.collection(_collection).doc(uid).get();
      if (doc.exists && doc.data() != null) {
        final firestoreProfile = UserProfile.fromMap(doc.data()!);
        profile.value = firestoreProfile;
        await _saveToCache(firestoreProfile);
      } else if (cached == null) {
        // New user — create empty profile
        profile.value = UserProfile.empty(uid);
      }
    } catch (e) {
      Get.log('⚠️ Failed to load profile: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Saves profile to Firestore and local cache
  Future<bool> saveProfile(UserProfile updatedProfile) async {
    try {
      isLoading.value = true;
      final now = DateTime.now();
      final toSave = updatedProfile.copyWith(
        updatedAt: now,
        createdAt: updatedProfile.createdAt ?? now,
      );

      await _firestore
          .collection(_collection)
          .doc(toSave.uid)
          .set(toSave.toMap(), SetOptions(merge: true));

      profile.value = toSave;
      await _saveToCache(toSave);
      return true;
    } catch (e) {
      Get.log('⚠️ Failed to save profile: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _saveToCache(UserProfile p) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileCacheKey, jsonEncode(p.toMap()));
  }

  Future<UserProfile?> _loadFromCache() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_profileCacheKey);
    if (raw == null) return null;
    try {
      return UserProfile.fromMap(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_profileCacheKey);
    profile.value = null;
  }
}
