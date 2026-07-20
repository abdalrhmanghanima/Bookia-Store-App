import 'package:bookia_store_app/domain/home/entities/product_entity.dart';
import 'package:bookia_store_app/domain/home/entities/slider_entity.dart';

class HomeState {
  final List<SliderEntity> sliders;
  final List<ProductEntity> bestSellers;

  const HomeState({
    this.sliders = const [],
    this.bestSellers = const [],
  });

  HomeState copyWith({
    List<SliderEntity>? sliders,
    List<ProductEntity>? latestProducts,
  }) {
    return HomeState(
      sliders: sliders ?? this.sliders,
      bestSellers: latestProducts ?? bestSellers,
    );
  }
}