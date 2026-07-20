import 'package:bookia_store_app/domain/auth/entity/logout/logout_entity.dart';

class LogoutModel extends LogoutEntity {
  const LogoutModel({
    required super.data,
    required super.message,
    required super.error,
    required super.status,
  });

  factory LogoutModel.fromJson(Map<String, dynamic> json) {
    return LogoutModel(
      data: List<dynamic>.from(json['data'] ?? []),
      message: json['message'] ?? '',
      error: List<dynamic>.from(json['error'] ?? []),
      status: json['status'] ?? 0,
    );
  }
}