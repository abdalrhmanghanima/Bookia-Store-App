import 'package:bookia_store_app/domain/auth/entity/logout/logout_entity.dart';
import 'package:bookia_store_app/domain/auth/repository/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  Future<LogoutEntity> call() {
    return repository.logout();
  }
}