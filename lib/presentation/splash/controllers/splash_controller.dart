import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:networsys_task/core/routes/app_routes.dart';
import 'package:networsys_task/services/storage_services.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _checkAuth();
  }

  void _checkAuth() async {
    // 3 second wait for splash animation
    await Future.delayed(const Duration(seconds: 3));
    
    try {
      // Direct access to storage service
      final storage = Get.find<StorageServices>();
      final token = storage.getToken();
      
      debugPrint("Auth Token: $token");

      if (token != null && token.isNotEmpty) {
        Get.offAllNamed(AppRoutes.home);
      } else {
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      debugPrint("Splash Navigation Error: $e");
      // Fallback to login if something goes wrong
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
