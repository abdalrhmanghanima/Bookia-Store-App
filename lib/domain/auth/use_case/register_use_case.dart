import 'package:bookia_store_app/domain/auth/entity/register/register_response_entity.dart';
import 'package:bookia_store_app/domain/auth/repository/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);
  Future<RegisterResponseEntity> call({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) {
    return repository.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
  }
}
