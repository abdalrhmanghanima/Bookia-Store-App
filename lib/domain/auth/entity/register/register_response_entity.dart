import 'register_data_entity.dart';

class RegisterResponseEntity {
  final RegisterDataEntity data;
  final String message;
  final List<dynamic> error;
  final int status;

  const RegisterResponseEntity({
    required this.data,
    required this.message,
    required this.error,
    required this.status,
  });
}