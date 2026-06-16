import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:networsys_task/core/routes/app_routes.dart';
import 'package:networsys_task/services/storage_services.dart';
import '../../products/views/product_list_view.dart';
import '../controllers/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const ProductListView(),
      const Center(child: Text("Profile")),
    ];
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            onPressed: () {
              Get.find<StorageServices>().clearToken();
              Get.offAllNamed(AppRoutes.login);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Obx(() => pages[controller.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: (index) => controller.currentIndex.value = index,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Products'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
