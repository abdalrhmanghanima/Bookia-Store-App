import 'package:bookia_store_app/core/constants/pref_keys.dart';
import 'package:bookia_store_app/core/helpers/pref_helper.dart';
import 'package:bookia_store_app/data/auth/data_source/auth_remote_data_source.dart';
import 'package:bookia_store_app/domain/auth/entity/login/login_response_entity.dart';
import 'package:bookia_store_app/domain/auth/entity/logout/logout_entity.dart';
import 'package:bookia_store_app/domain/auth/entity/register/register_response_entity.dart';
import 'package:bookia_store_app/domain/auth/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource dataSource;
  AuthRepositoryImpl(this.dataSource);
  @override
  Future<RegisterResponseEntity> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final model = await dataSource.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
    await PrefHelper.setString(PrefKeys.token, model.data.token);
    return model;
  }

  @override
  Future<LoginResponseEntity> login({
    required String email,
    required String password,
  }) async {
    final model = await dataSource.login(email: email, password: password);
    await PrefHelper.setString(PrefKeys.token, model.data.token);
    return model;
  }
  @override
  Future<LogoutEntity> logout() async {
    return await dataSource.logout();
  }
}
