import 'package:bookia_store_app/core/constants/pref_keys.dart';
import 'package:bookia_store_app/core/helpers/pref_helper.dart';
import 'package:bookia_store_app/domain/auth/entity/login/login_response_entity.dart';
import 'package:bookia_store_app/domain/auth/use_case/login_use_case.dart';
import 'package:bookia_store_app/presentation/auth/provider/register/register_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginNotifier extends AsyncNotifier<LoginResponseEntity?> {
  @override
  Future<LoginResponseEntity?> build() async {
    return null;
  }

  Future<bool> login({required String email, required String password}) async {
    try {
      state = const AsyncLoading();

      final result = await ref
          .read(loginProviderUseCase)
          .call(email: email, password: password);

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

final loginProviderUseCase = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.read(authRepoProvider));
});
