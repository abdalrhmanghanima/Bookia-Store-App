import 'package:bookia_store_app/core/app_provider.dart';
import 'package:bookia_store_app/core/constants/pref_keys.dart';
import 'package:bookia_store_app/core/helpers/pref_helper.dart';
import 'package:bookia_store_app/data/auth/data_source/auth_remote_data_source.dart';
import 'package:bookia_store_app/data/auth/data_source/auth_remote_data_source_impl.dart';
import 'package:bookia_store_app/data/auth/repository/auth_repository_impl.dart';
import 'package:bookia_store_app/domain/auth/entity/register/register_response_entity.dart';
import 'package:bookia_store_app/domain/auth/repository/auth_repository.dart';
import 'package:bookia_store_app/domain/auth/use_case/register_use_case.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegisterNotifier extends AsyncNotifier<RegisterResponseEntity?> {
  @override
  Future<RegisterResponseEntity?> build() async {
    return null;
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      state = const AsyncLoading();

      final result = await ref.read(registerUseCaseProvider).call(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      state = AsyncData(result);

      if (result.status == 200 || result.status == 201) {
        await PrefHelper.setString(PrefKeys.token, result.data.token);
        return true;
      }

      return false;
    } catch (e, s) {
      state = AsyncError(e, s);
      return false;
    }
  }
}

final authRemoteDataProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(ref.read(dioProvider));
});
final authRepoProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.read(authRemoteDataProvider));
});
final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  return RegisterUseCase(ref.read(authRepoProvider));
});
