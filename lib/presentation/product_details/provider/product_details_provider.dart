import 'package:bookia_store_app/domain/home/entities/product_entity.dart';
import 'package:bookia_store_app/presentation/product_details/provider/product_details_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final productDetailsProvider = AsyncNotifierProviderFamily<
    ProductDetailsNotifier,
    ProductEntity,
    int>(
  ProductDetailsNotifier.new,
);