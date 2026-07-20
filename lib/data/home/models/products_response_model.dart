import 'package:bookia_store_app/domain/home/entities/products_response_entity.dart';
import 'products_data_model.dart';

class ProductsResponseModel extends ProductsResponseEntity {
  const ProductsResponseModel({
    required super.data,
    required super.message,
    required super.error,
    required super.status,
  });

  factory ProductsResponseModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProductsResponseModel(
      data: ProductsDataModel.fromJson(
        json['data'] as Map<String, dynamic>? ?? {},
      ),
      message: json['message'] ?? '',
      error: json['error'] as List<dynamic>? ?? [],
      status: json['status'] ?? 0,
    );
  }
}