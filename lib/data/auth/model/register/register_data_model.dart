import 'package:bookia_store_app/domain/auth/entity/register/register_data_entity.dart';

import 'user_model.dart';
class RegisterDataModel extends RegisterDataEntity {
  RegisterDataModel({
    required super.user,
    required super.token,
  });

  factory RegisterDataModel.fromJson(Map<String, dynamic> json) {
    return RegisterDataModel(
      user: UserModel.fromJson(json['user']),
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': (user as UserModel).toJson(),
      'token': token,
    };
  }
}