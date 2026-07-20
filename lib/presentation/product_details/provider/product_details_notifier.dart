import 'package:bookia_store_app/domain/home/entities/product_entity.dart';
import 'package:bookia_store_app/domain/home/use_cases/get_product_details_use_case.dart';
import 'package:bookia_store_app/presentation/home/tabs/home/provider/get_home_data_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductDetailsNotifier extends FamilyAsyncNotifier<ProductEntity,int>{
  @override
  Future<ProductEntity> build(int id) async{
    return await ref.read(productDetailsUseCaseProvider).call(id);
  }
}
final productDetailsUseCaseProvider = Provider<GetProductDetailsUseCase>((ref){
  return GetProductDetailsUseCase(ref.read(homeRepoProvider));
});