import 'package:bookia_store_app/core/app_provider.dart';
import 'package:bookia_store_app/data/home/data_source/home_remote_data_source.dart';
import 'package:bookia_store_app/data/home/data_source/home_remote_data_source_impl.dart';
import 'package:bookia_store_app/data/home/repository/home_repository_impl.dart';
import 'package:bookia_store_app/domain/home/entities/product_entity.dart';
import 'package:bookia_store_app/domain/home/entities/slider_entity.dart';
import 'package:bookia_store_app/domain/home/repository/home_repository.dart';
import 'package:bookia_store_app/domain/home/use_cases/get_best_sellers_use_case.dart';
import 'package:bookia_store_app/domain/home/use_cases/get_sliders_use_case.dart';
import 'package:bookia_store_app/presentation/home/tabs/home/provider/home_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetHomeDataNotifier extends AsyncNotifier<HomeState> {
  @override
  Future<HomeState> build() async {
    return await getHomeData();
  }

  Future<HomeState> getHomeData() async {
    final results = await Future.wait([
      ref.read(getSlidersUseCaseProvider).call(),
      ref.read(getBestSellersUseCaseProvider).call(),
    ]);

    return HomeState(
      sliders: results[0] as List<SliderEntity>,
      bestSellers: results[1] as List<ProductEntity>,
    );
  }
}

final homeDataSourceProvider = Provider<HomeRemoteDataSource>((ref) {
  return HomeRemoteDataSourceImpl(ref.read(dioProvider));
});
final homeRepoProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(ref.read(homeDataSourceProvider));
});
final getSlidersUseCaseProvider = Provider<GetSlidersUseCase>((ref) {
  return GetSlidersUseCase(ref.read(homeRepoProvider));
});
final getBestSellersUseCaseProvider = Provider<GetBestSellersUseCase>((ref) {
  return GetBestSellersUseCase(ref.read(homeRepoProvider));
});
