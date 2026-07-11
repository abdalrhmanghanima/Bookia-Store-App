import 'package:bookia_store_app/data/datasource/remote/dio/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<DioClient>((ref) {
  return DioClient();
});