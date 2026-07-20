import 'package:bookia_store_app/data/auth/model/login/login_response_model.dart';
import 'package:bookia_store_app/data/auth/model/logout/logout_model.dart';
import 'package:bookia_store_app/data/auth/model/register/register_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<RegisterResponseModel> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,

  });
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  });
  Future<LogoutModel> logout();
}