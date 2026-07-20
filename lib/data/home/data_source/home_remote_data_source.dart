import 'package:bookia_store_app/data/home/models/product_model.dart';
import 'package:bookia_store_app/data/home/models/slider_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<SliderModel>> getSlider();
  Future<List<ProductModel>> getBestSellers();
  Future<ProductModel> getProductDetails(int id);
}