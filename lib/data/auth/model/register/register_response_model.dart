import 'package:bookia_store_app/data/auth/model/register/register_data_model.dart';
import 'package:bookia_store_app/domain/auth/entity/register/register_response_entity.dart';

class RegisterResponseModel extends RegisterResponseEntity {
  RegisterResponseModel({
    required super.data,
    required super.message,
    required super.error,
    required super.status,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterResponseModel(
      data: RegisterDataModel.fromJson(json['data']),
      message: json['message'] ?? '',
      error: List<dynamic>.from(json['error'] ?? []),
      status: json['status'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': (data as RegisterDataModel).toJson(),
      'message': message,
      'error': error,
      'status': status,
    };
  }
}