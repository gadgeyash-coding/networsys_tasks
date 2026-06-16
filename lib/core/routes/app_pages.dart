import 'package:get/get.dart';
import 'package:networsys_task/core/routes/app_routes.dart';
import 'package:networsys_task/presentation/auth/bindings/auth_binding.dart';
import 'package:networsys_task/presentation/home/bindings/home_binding.dart';
import 'package:networsys_task/presentation/splash/bindings/splash_binding.dart';

import '../../presentation/auth/views/login_screen.dart';
import '../../presentation/home/views/home_screen.dart';
import '../../presentation/splash/views/splash_screen.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
  ];
}
