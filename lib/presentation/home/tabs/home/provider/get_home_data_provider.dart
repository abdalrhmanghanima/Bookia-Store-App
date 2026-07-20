import 'package:bookia_store_app/presentation/home/tabs/home/provider/get_home_data_notifier.dart';
import 'package:bookia_store_app/presentation/home/tabs/home/provider/home_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final homeDataProvider =
AsyncNotifierProvider<GetHomeDataNotifier, HomeState>(
  GetHomeDataNotifier.new,
);