import 'package:bookia_store_app/domain/home/entities/products_data_entity.dart';

import 'product_model.dart';
import 'meta_model.dart';
import 'links_model.dart';

class ProductsDataModel extends ProductsDataEntity {
  const ProductsDataModel({
    required super.products,
    required super.meta,
    required super.links,
  });

  factory ProductsDataModel.fromJson(Map<String, dynamic> json) {
    return ProductsDataModel(
      products: (json['products'] as List<dynamic>? ?? [])
          .map(
            (product) => ProductModel.fromJson(
          product as Map<String, dynamic>,
        ),
      )
          .toList(),

      meta: MetaModel.fromJson(
        json['meta'] as Map<String, dynamic>? ?? {},
      ),

      links: LinksModel.fromJson(
        json['links'] as Map<String, dynamic>? ?? {},
      ),
    );
  }
}