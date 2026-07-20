import 'package:bookia_store_app/domain/auth/entity/login/login_response_entity.dart';
import 'package:bookia_store_app/domain/auth/entity/logout/logout_entity.dart';
import 'package:bookia_store_app/domain/auth/entity/register/register_response_entity.dart';

abstract class AuthRepository {
  Future<RegisterResponseEntity> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,

  });
  Future<LoginResponseEntity> login({
    required String email,
    required String password,
  });
  Future<LogoutEntity> logout();
}