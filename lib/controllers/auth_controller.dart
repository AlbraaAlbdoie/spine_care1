import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find();

  // Firebase instances
  final FirebaseAuth auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  
  late Rx<User?> _user;
  
  // Loading state for UI feedback
  final RxBool isLoading = false.obs;
  
  // Getter for current user
  User? get currentUser => _user.value;
  bool get isLoggedIn => _user.value != null;

  @override
  void onReady() {
    super.onReady();
    // Use onReady to ensure the context is fully initialized before navigating
    _user = Rx<User?>(auth.currentUser);
    _user.bindStream(auth.userChanges());
    ever(_user, _initialScreen);
  }

  void _initialScreen(User? user) {
    // Add a small delay to ensure the Splash Screen is visible and context is ready
    Future.delayed(const Duration(milliseconds: 500), () {
      if (user == null) {
        debugPrint('🔓 User not logged in, redirecting to login...');
        Get.offAllNamed('/login');
      } else {
        debugPrint('✅ User logged in: ${user.email}');
        Get.offAllNamed('/home');
      }
    });
  }

  // Register with Email & Password
  Future<void> register(String email, String password) async {
    try {
      isLoading.value = true;
      debugPrint('📝 Attempting to register: $email');
      
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      debugPrint('✅ Registration successful: ${userCredential.user?.email}');
      
      Get.snackbar(
        'success'.tr,
        'account_created'.tr,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } on FirebaseAuthException catch (e) {
      debugPrint('❌ Registration error: ${e.code}');
      
      String errorMessage = _getErrorMessage(e.code);
      
      Get.snackbar(
        'error'.tr,
        errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 4),
      );
    } catch (e) {
      debugPrint('❌ Unexpected error: $e');
      Get.snackbar(
        'error'.tr,
        'unexpected_error'.tr,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Login with Email & Password
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      debugPrint('🔐 Attempting to login: $email');
      
      UserCredential userCredential = await auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      debugPrint('✅ Login successful: ${userCredential.user?.email}');
      
      Get.snackbar(
        'success'.tr,
        'welcome_back'.tr,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } on FirebaseAuthException catch (e) {
      debugPrint('❌ Login error: ${e.code}');
      
      String errorMessage = _getErrorMessage(e.code);
      
      Get.snackbar(
        'error'.tr,
        errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 4),
      );
    } catch (e) {
      debugPrint('❌ Unexpected error: $e');
      Get.snackbar(
        'error'.tr,
        'unexpected_error'.tr,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Google Sign-In
  Future<void> googleSignIn() async {
    try {
      isLoading.value = true;
      debugPrint('🔐 Attempting Google Sign-In...');
      
      // Trigger Google Sign-In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      if (googleUser == null) {
        debugPrint('⚠️ Google Sign-In cancelled by user');
        isLoading.value = false;
        return;
      }

      // Obtain auth details
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Create credentials
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase
      UserCredential userCredential = await auth.signInWithCredential(credential);

      debugPrint('✅ Google Sign-In successful: ${userCredential.user?.email}');
      
      Get.snackbar(
        'success'.tr,
        'welcome_back'.tr,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } on FirebaseAuthException catch (e) {
      debugPrint('❌ Google Sign-In Firebase error: ${e.code}');
      
      String errorMessage = _getErrorMessage(e.code);
      
      Get.snackbar(
        'error'.tr,
        errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 4),
      );
    } catch (e) {
      debugPrint('❌ Google Sign-In error: $e');
      Get.snackbar(
        'error'.tr,
        'google_signin_failed'.tr,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      debugPrint('🔓 Logging out...');
      
      await auth.signOut();
      await _googleSignIn.signOut();
      
      debugPrint('✅ Logout successful');
      
      Get.snackbar(
        'success'.tr,
        'logged_out'.tr,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      debugPrint('❌ Logout error: $e');
    }
  }

  // Helper method to get localized error messages
  String _getErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'weak-password':
        return 'weak_password'.tr;
      case 'email-already-in-use':
        return 'email_in_use'.tr;
      case 'invalid-email':
        return 'invalid_email'.tr;
      case 'user-not-found':
        return 'user_not_found'.tr;
      case 'wrong-password':
        return 'wrong_password'.tr;
      case 'user-disabled':
        return 'user_disabled'.tr;
      case 'too-many-requests':
        return 'too_many_requests'.tr;
      case 'operation-not-allowed':
        return 'operation_not_allowed'.tr;
      case 'network-request-failed':
        return 'network_error'.tr;
      default:
        return 'auth_error'.tr + ': $errorCode';
    }
  }
}
