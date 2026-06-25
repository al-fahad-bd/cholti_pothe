import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirebaseAuthService extends GetxService {
  static FirebaseAuthService get to => Get.find();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final Rx<User?> currentUser = Rx<User?>(null);
  final RxBool isSignedIn = false.obs;

  static const String _uidKey = 'anonymous_uid';

  @override
  void onInit() {
    super.onInit();
    _auth.authStateChanges().listen((user) {
      currentUser.value = user;
      isSignedIn.value = user != null;
    });
    currentUser.value = _auth.currentUser;
    isSignedIn.value = _auth.currentUser != null;
  }

  /// Signs in anonymously. If already signed in, returns immediately.
  Future<void> signInAnonymously() async {
    try {
      if (_auth.currentUser != null) {
        currentUser.value = _auth.currentUser;
        isSignedIn.value = true;
        return;
      }

      final UserCredential credential = await _auth.signInAnonymously();
      currentUser.value = credential.user;
      isSignedIn.value = true;

      if (credential.user != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_uidKey, credential.user!.uid);
      }
    } on FirebaseAuthException catch (e) {
      Get.log('⚠️ Anonymous sign-in failed: ${e.message}');
    } catch (e) {
      Get.log('⚠️ Anonymous sign-in error: $e');
    }
  }

  /// Returns the current user UID
  Future<String?> getUid() async {
    if (_auth.currentUser != null) return _auth.currentUser!.uid;
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_uidKey);
  }

  /// Whether the user was previously authenticated
  Future<bool> wasPreviouslyAuthenticated() async {
    if (_auth.currentUser != null) return true;
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_uidKey);
  }
}
