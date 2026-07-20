import 'package:bookia_store_app/domain/home/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.discount,
    required super.priceAfterDiscount,
    required super.stock,
    required super.bestSeller,
    required super.image,
    required super.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      discount: json['discount'] ?? 0,
      priceAfterDiscount:
      (json['price_after_discount'] as num?)?.toDouble() ?? 0.0,
      stock: json['stock'] ?? 0,
      bestSeller: json['best_seller'] == 1,
      image: json['image'] ?? '',
      category: json['category'] ?? '',
    );
  }
}