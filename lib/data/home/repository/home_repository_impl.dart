import 'package:bookia_store_app/data/home/data_source/home_remote_data_source.dart';
import 'package:bookia_store_app/domain/home/entities/product_entity.dart';
import 'package:bookia_store_app/domain/home/entities/slider_entity.dart';
import 'package:bookia_store_app/domain/home/repository/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource dataSource;
  HomeRepositoryImpl(this.dataSource);
  @override
  Future<List<ProductEntity>> getBestSellers() {
    return dataSource.getBestSellers();
  }

  @override
  Future<List<SliderEntity>> getSlider() {
    return dataSource.getSlider();
  }
  @override
  Future<ProductEntity> getProductDetails(int id) async {
    return await dataSource.getProductDetails(id);
  }
}
