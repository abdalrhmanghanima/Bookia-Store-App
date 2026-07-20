import 'package:bookia_store_app/domain/profile/entity/profile_entity.dart';
import 'package:bookia_store_app/domain/profile/repository/profile_repository.dart';
class GetProfileUseCase {
  final ProfileRepository repository;

  GetProfileUseCase({
    required this.repository,
  });

  Future<ProfileEntity> call() {
    return repository.getProfile();
  }
}