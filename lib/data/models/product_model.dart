import 'package:networsys_task/core/utils/app_string.dart';
import 'package:networsys_task/domain/entities/product_entity.dart';

class ProductModel extends ProductEntity{
  ProductModel({required super.id, required super.name});
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json[AppString.id],
        name: json[AppString.name]?? AppString.unknown,
    );
  }

}