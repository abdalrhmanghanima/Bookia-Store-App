import 'package:bookia_store_app/domain/profile/entity/profile_entity.dart';
abstract class ProfileRepository {
  Future<ProfileEntity> getProfile();
}