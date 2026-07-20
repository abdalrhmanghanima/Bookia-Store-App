import 'package:bookia_store_app/domain/profile/entity/profile_entity.dart';
import 'package:bookia_store_app/presentation/home/tabs/profile/provider/get_profile_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getProfileProvider =
AsyncNotifierProvider<GetProfileNotifier, ProfileEntity?>(
  GetProfileNotifier.new,
);