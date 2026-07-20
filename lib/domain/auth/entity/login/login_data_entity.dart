import 'package:bookia_store_app/domain/auth/entity/register/user_entity.dart';

class LoginDataEntity {
  final UserEntity user;
  final String token;

  const LoginDataEntity({
    required this.user,
    required this.token,
  });
}