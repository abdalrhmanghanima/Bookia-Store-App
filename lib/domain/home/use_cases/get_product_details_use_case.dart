import 'package:bookia_store_app/domain/home/entities/product_entity.dart';
import 'package:bookia_store_app/domain/home/repository/home_repository.dart';

class GetProductDetailsUseCase {
  final HomeRepository repository;

  GetProductDetailsUseCase(this.repository);

  Future<ProductEntity> call(int id) {
    return repository.getProductDetails(id);
  }
}