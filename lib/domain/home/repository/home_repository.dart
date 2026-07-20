import 'package:bookia_store_app/domain/home/entities/product_entity.dart';
import 'package:bookia_store_app/domain/home/entities/slider_entity.dart';

abstract class HomeRepository {
  Future<List<SliderEntity>> getSlider();
  Future<List<ProductEntity>> getBestSellers();
  Future<ProductEntity> getProductDetails(int id);
}