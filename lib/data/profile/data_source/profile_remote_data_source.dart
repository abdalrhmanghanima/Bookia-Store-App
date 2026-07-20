import 'package:bookia_store_app/data/profile/model/profile_model.dart';
abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();
}