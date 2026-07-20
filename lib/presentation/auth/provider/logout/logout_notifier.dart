import 'package:bookia_store_app/core/constants/pref_keys.dart';
import 'package:bookia_store_app/core/helpers/pref_helper.dart';
import 'package:bookia_store_app/domain/auth/entity/logout/logout_entity.dart';
import 'package:bookia_store_app/domain/auth/use_case/logout_use_case.dart';
import 'package:bookia_store_app/presentation/auth/provider/register/register_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LogoutNotifier extends AsyncNotifier<LogoutEntity?> {
  @override
  Future<LogoutEntity?> build() async {
    return null;
  }

  Future<bool> logout() async {
    try {
      state = const AsyncLoading();

      final result = await ref.read(logoutUseCaseProvider).call();

      state = AsyncData(result);

      if (result.status == 200) {
        await PrefHelper.remove(PrefKeys.token);
        return true;
      }

      return false;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }
}
final logoutUseCaseProvider =  Provider<LogoutUseCase>((ref){
  return LogoutUseCase(ref.read(authRepoProvider));
});