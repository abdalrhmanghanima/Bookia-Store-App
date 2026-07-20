import 'package:bookia_store_app/domain/auth/entity/login/login_response_entity.dart';
import 'package:bookia_store_app/domain/auth/repository/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase(this.repository);
  Future<LoginResponseEntity> call({
    required String email,
    required String password,
  }) {
    return repository.login(email: email, password: password);
  }
}
