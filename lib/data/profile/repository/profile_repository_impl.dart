import 'package:bookia_store_app/data/profile/data_source/profile_remote_data_source.dart';
import 'package:bookia_store_app/domain/profile/entity/profile_entity.dart';
import 'package:bookia_store_app/domain/profile/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository{
  final ProfileRemoteDataSource dataSource;
  ProfileRepositoryImpl(this.dataSource);
  @override
  Future<ProfileEntity> getProfile() async {
    return await dataSource.getProfile();
  }
}