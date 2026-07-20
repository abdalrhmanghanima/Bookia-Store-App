import 'package:bookia_store_app/core/app_url/app_url.dart';
import 'package:bookia_store_app/data/auth/data_source/auth_remote_data_source.dart';
import 'package:bookia_store_app/data/auth/model/login/login_response_model.dart';
import 'package:bookia_store_app/data/auth/model/logout/logout_model.dart';
import 'package:bookia_store_app/data/auth/model/register/register_response_model.dart';
import 'package:bookia_store_app/data/datasource/remote/dio/dio_client.dart';
import 'package:dio/dio.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;
  AuthRemoteDataSourceImpl(this.dioClient);
  @override
  Future<RegisterResponseModel> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final formData = FormData.fromMap({
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
      });

      final response = await dioClient.post(
        AppUrls.register,
        formData: formData,
      );

      return RegisterResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? e.message);
    }
  }

  @override
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final formData = FormData.fromMap({'email': email, 'password': password});

      final response = await dioClient.post(AppUrls.login, formData: formData);

      return LoginResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<LogoutModel> logout() async {
    try {

      final response = await dioClient.post(
        AppUrls.logout,
      );

      return LogoutModel.fromJson(response.data);
    }on DioException catch (e) {
      throw Exception(e.toString());
    }
  }
}
