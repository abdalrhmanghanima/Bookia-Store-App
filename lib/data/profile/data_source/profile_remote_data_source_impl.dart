import 'package:bookia_store_app/core/app_url/app_url.dart';
import 'package:bookia_store_app/data/datasource/remote/dio/dio_client.dart';
import 'package:bookia_store_app/data/profile/data_source/profile_remote_data_source.dart';
import 'package:bookia_store_app/data/profile/model/profile_model.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource{
  final DioClient dioClient;
  ProfileRemoteDataSourceImpl(this.dioClient);
  @override
  Future<ProfileModel> getProfile() async {
    final response = await dioClient.get(
      AppUrls.profile,
    );

    return ProfileModel.fromJson(response.data);
  }
}