import 'package:bookia_store_app/domain/home/entities/slider_entity.dart';
import 'package:bookia_store_app/domain/home/repository/home_repository.dart';

class GetSlidersUseCase {
  final HomeRepository repository;
  GetSlidersUseCase(this.repository);
  Future<List<SliderEntity>> call() {
    return repository.getSlider();
  }
}
