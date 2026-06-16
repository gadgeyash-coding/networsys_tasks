import 'package:get/get.dart';
import 'package:networsys_task/domain/entities/product_entity.dart';
import 'package:networsys_task/domain/repositories/product_repository.dart';
import 'package:networsys_task/data/repositories/product_repository_impl.dart';

class ProductController extends GetxController {
  final ProductRepository _productRepository = Get.find<ProductRepositoryImpl>();

  var productList = <ProductEntity>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      final products = await _productRepository.getProducts();
      productList.assignAll(products);
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch products");
    } finally {
      isLoading.value = false;
    }
  }
}
