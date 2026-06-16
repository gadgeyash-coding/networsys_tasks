import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:networsys_task/data/repositories/auth_repository_impl.dart';
import 'package:networsys_task/core/routes/app_routes.dart';
import 'package:networsys_task/services/storage_services.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  var isLoading = false.obs;
  var isPasswordVisible = false.obs;

  // Professional way: Dependency Injection se repository uthana
  final AuthRepositoryImpl _authRepository = Get.find<AuthRepositoryImpl>();

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";
    }
    if (!GetUtils.isEmail(value)) {
      return "Enter a valid email";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  void doLogin() async {
    if (formKey.currentState!.validate()) {
      try {
        isLoading.value = true;
        
        // Dummy API (reqres.in) ke liye email: eve.holt@reqres.in use karein
        final token = await _authRepository.login(
          emailController.text.trim(),
          passwordController.text.trim(),
        );
        
        await Get.find<StorageServices>().saveToken(token);
        Get.offAllNamed(AppRoutes.home);
        
      } catch (e) {
        Get.snackbar(
          "Login Failed",
          "Try using email: eve.holt@reqres.in",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red,
        );
      } finally {
        isLoading.value = false;
      }
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
