import 'user_entity.dart';

class RegisterDataEntity {
  final UserEntity user;
  final String token;

  const RegisterDataEntity({
    required this.user,
    required this.token,
  });
}