import 'products_data_entity.dart';

class ProductsResponseEntity {
  final ProductsDataEntity data;
  final String message;
  final List<dynamic> error;
  final int status;

  const ProductsResponseEntity({
    required this.data,
    required this.message,
    required this.error,
    required this.status,
  });

  ProductsResponseEntity copyWith({
    ProductsDataEntity? data,
    String? message,
    List<dynamic>? error,
    int? status,
  }) {
    return ProductsResponseEntity(
      data: data ?? this.data,
      message: message ?? this.message,
      error: error ?? this.error,
      status: status ?? this.status,
    );
  }
}