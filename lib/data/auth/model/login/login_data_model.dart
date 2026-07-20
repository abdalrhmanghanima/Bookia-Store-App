import 'package:bookia_store_app/data/auth/model/register/user_model.dart';
import 'package:bookia_store_app/domain/auth/entity/login/login_data_entity.dart';

class LoginDataModel extends LoginDataEntity {
  LoginDataModel({
    required super.user,
    required super.token,
  });

  factory LoginDataModel.fromJson(Map<String, dynamic> json) {
    return LoginDataModel(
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