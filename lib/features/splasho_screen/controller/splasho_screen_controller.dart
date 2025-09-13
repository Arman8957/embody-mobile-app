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

      if (token == null || token.isEmpty) {
        Get.toNamed(AppRoute.loginScreen);
      } else {
        debugPrint('✅ Token found: $token');
        debugPrint('✅ User ID found: $userId');
        Get.offAllNamed(AppRoute.bottomNavBar);
      }
    } catch (e) {
      // debugPrint('❌ Authentication error: $e\nStack trace: $stackTrace');
      Get.snackbar('Error', 'Failed to check authentication: $e');
    }
  }
}
