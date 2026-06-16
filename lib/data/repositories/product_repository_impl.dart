import 'package:networsys_task/core/network/dio_client.dart';
import 'package:networsys_task/core/utils/api_end_point.dart';
import 'package:networsys_task/data/models/product_model.dart';
import 'package:networsys_task/domain/entities/product_entity.dart';
import 'package:networsys_task/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final DioClient dioClient;

  ProductRepositoryImpl(this.dioClient);

  @override
  Future<List<ProductEntity>> getProducts() async {
    try {
      final response = await dioClient.dio.get(ApiEndPoint.products);
      final List data = response.data['data'];
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception("Failed to load products");
    }
  }
}
