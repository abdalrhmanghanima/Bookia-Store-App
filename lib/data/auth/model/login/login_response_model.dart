import 'package:bookia_store_app/domain/auth/entity/login/login_response_entity.dart';

import 'login_data_model.dart';
class LoginResponseModel extends LoginResponseEntity {
  LoginResponseModel({
    required super.data,
    required super.message,
    required super.error,
    required super.status,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      data: LoginDataModel.fromJson(json['data']),
      message: json['message'] ?? '',
      error: List<dynamic>.from(json['error'] ?? []),
      status: json['status'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': (data as LoginDataModel).toJson(),
      'message': message,
      'error': error,
      'status': status,
    };
  }
}