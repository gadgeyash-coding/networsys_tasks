import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:networsys_task/core/bindings/initial_binding.dart';
import 'package:networsys_task/core/routes/app_pages.dart';
import 'package:networsys_task/core/routes/app_routes.dart';
import 'package:networsys_task/core/utils/app_string.dart';
import 'package:networsys_task/services/storage_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServices();
  runApp(const MyApp());
}

Future<void> initServices() async {
  await Get.putAsync(() => StorageServices().init());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppString.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E3C72),
          brightness: Brightness.light,
        ),
      ),
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
      defaultTransition: Transition.cupertino,
    );
  }
}
