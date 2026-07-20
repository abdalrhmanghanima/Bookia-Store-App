import 'package:bookia_store_app/domain/profile/entity/profile_entity.dart';
import 'user_model.dart';
class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.data,
    required super.message,
    required super.error,
    required super.status,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      data: UserModel.fromJson(json['data']),
      message: json['message'] ?? '',
      error: List<dynamic>.from(json['error'] ?? []),
      status: json['status'] ?? 0,
    );
  }
}