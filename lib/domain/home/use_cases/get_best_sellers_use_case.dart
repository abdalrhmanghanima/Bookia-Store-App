import 'package:bookia_store_app/domain/home/entities/product_entity.dart';
import 'package:bookia_store_app/domain/home/repository/home_repository.dart';

class GetBestSellersUseCase {
  final HomeRepository repository;
  GetBestSellersUseCase(this.repository);
  Future<List<ProductEntity>> call(){
    return repository.getBestSellers();
  }
}