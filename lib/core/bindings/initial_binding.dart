import 'package:get/get.dart';
import 'package:networsys_task/core/network/dio_client.dart';
import 'package:networsys_task/data/repositories/auth_repository_impl.dart';
import 'package:networsys_task/data/repositories/product_repository_impl.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DioClient(), fenix: true);
    Get.lazyPut(() => AuthRepositoryImpl(Get.find()), fenix: true);
    Get.lazyPut(() => ProductRepositoryImpl(Get.find()), fenix: true);
  }
}
