import 'package:bookia_store_app/core/app_provider.dart';
import 'package:bookia_store_app/data/profile/data_source/profile_remote_data_source.dart';
import 'package:bookia_store_app/data/profile/data_source/profile_remote_data_source_impl.dart';
import 'package:bookia_store_app/data/profile/repository/profile_repository_impl.dart';
import 'package:bookia_store_app/domain/profile/entity/profile_entity.dart';
import 'package:bookia_store_app/domain/profile/repository/profile_repository.dart';
import 'package:bookia_store_app/domain/profile/use_case/get_profile_use_case.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetProfileNotifier extends AsyncNotifier<ProfileEntity?> {
  @override
  Future<ProfileEntity?> build() async {
  return await ref.read(getProfileUseCaseProvider).call();
  }
  }
final profileDataSourceProvider = Provider<ProfileRemoteDataSource>((ref){
  return ProfileRemoteDataSourceImpl(ref.read(dioProvider));
});
final profileRepoProvider = Provider<ProfileRepository>((ref){
  return ProfileRepositoryImpl(ref.read(profileDataSourceProvider));
});
final getProfileUseCaseProvider = Provider<GetProfileUseCase>((ref) {
  return GetProfileUseCase(
    repository: ref.read(profileRepoProvider),
  );
});