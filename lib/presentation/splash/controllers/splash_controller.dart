import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:networsys_task/core/routes/app_routes.dart';
import 'package:networsys_task/services/storage_services.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    debugPrint("Splash: onReady triggered");
    _navigateToNext();
  }

  void _navigateToNext() async {
    // Thoda delay taaki logo dikhe
    await Future.delayed(const Duration(seconds: 3));
    
    try {
      debugPrint("Splash: Checking storage...");
      final storage = Get.find<StorageServices>();
      final token = storage.getToken();
      
      debugPrint("Splash: Token found -> $token");

      if (token != null && token.isNotEmpty) {
        debugPrint("Splash: Going to Home");
        Get.offAllNamed(AppRoutes.home);
      } else {
        debugPrint("Splash: Going to Login");
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      debugPrint("Splash Error: $e");
      // Fallback: Agar service na mile to bhi login par bhej do
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
