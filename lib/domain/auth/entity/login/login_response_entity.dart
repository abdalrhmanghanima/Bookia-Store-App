import 'login_data_entity.dart';

class LoginResponseEntity {
  final LoginDataEntity data;
  final String message;
  final List<dynamic> error;
  final int status;

  const LoginResponseEntity({
    required this.data,
    required this.message,
    required this.error,
    required this.status,
  });
}