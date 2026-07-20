import 'package:bookia_store_app/core/app_url/app_url.dart';
import 'package:bookia_store_app/data/datasource/remote/dio/dio_client.dart';
import 'package:bookia_store_app/data/home/data_source/home_remote_data_source.dart';
import 'package:bookia_store_app/data/home/models/product_model.dart';
import 'package:bookia_store_app/data/home/models/slider_model.dart';

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final DioClient dioClient;
  HomeRemoteDataSourceImpl(this.dioClient);
  @override
  Future<List<SliderModel>> getSlider() async {
    final response = await dioClient.get(AppUrls.sliders);

    final List<SliderModel> sliders = (response.data['data']['sliders'] as List)
        .map((e) => SliderModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return sliders;
  }

  @override
  Future<List<ProductModel>> getBestSellers() async {
    final response = await dioClient.get(AppUrls.bestSellers);

    final List<ProductModel> products =
        (response.data['data']['products'] as List)
            .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
            .toList();

    return products;
  }
  @override
  Future<ProductModel> getProductDetails(int id) async{
    final response = await dioClient.get("${AppUrls.products}/$id");
    return ProductModel.fromJson(response.data['data']);
  }
}
