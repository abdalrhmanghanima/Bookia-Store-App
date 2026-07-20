import 'product_entity.dart';
import 'meta_entity.dart';
import 'links_entity.dart';
class ProductsDataEntity {
  final List<ProductEntity> products;
  final MetaEntity meta;
  final LinksEntity links;

  const ProductsDataEntity({
    required this.products,
    required this.meta,
    required this.links,
  });

  ProductsDataEntity copyWith({
    List<ProductEntity>? products,
    MetaEntity? meta,
    LinksEntity? links,
  }) {
    return ProductsDataEntity(
      products: products ?? this.products,
      meta: meta ?? this.meta,
      links: links ?? this.links,
    );
  }
}