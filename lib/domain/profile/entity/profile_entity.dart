import 'package:bookia_store_app/domain/auth/entity/register/user_entity.dart';

class ProfileEntity {
  final UserEntity data;
  final String message;
  final List<dynamic> error;
  final int status;

  const ProfileEntity({
    required this.data,
    required this.message,
    required this.error,
    required this.status,
  });
}