import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    debugPrint('🔄 SplashController onInit: Starting authentication check');
    Future.delayed(const Duration(seconds: 2), () {
      checkAuthentication();
    });
  }

  // Function to check if user is authenticated
  Future<void> checkAuthentication() async {
    try {
      // Check if token exists
      final token = await StorageService.token;
      final userId = await StorageService.userId;
      final isEmailVerified = await StorageService.isEmailVerified;
      final refreshToken = await StorageService.refreshToken;

      if (token == null || userId == null || token.isEmpty || userId.isEmpty) {
        Get.snackbar('Failed', 'User not authenticated');
        Get.toNamed(AppRoute.loginScreen);
      } else if (isEmailVerified==false) {
        Get.snackbar('Failed', 'Email not verified');
        Get.toNamed(AppRoute.loginScreen);
      } else if (refreshToken == null || refreshToken.isEmpty) {
        Get.snackbar('Failed', 'Session expired, please login again');
        Get.toNamed(AppRoute.loginScreen);
      } else {
        debugPrint('✅ Token found: $token');
        debugPrint('✅ User ID found: $userId');
        debugPrint('✅ Email verified: $isEmailVerified');
        debugPrint('✅ Refresh Token found: $refreshToken');
        Get.offAllNamed(AppRoute.bottomNavBar);
      }
    } catch (e) {
      // debugPrint('❌ Authentication error: $e\nStack trace: $stackTrace');
      Get.snackbar('Error', 'Failed to check authentication: $e');
    }
  }
}
