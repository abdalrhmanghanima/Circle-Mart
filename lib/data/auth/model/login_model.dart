import 'package:circle_mart_app/data/auth/model/user_model.dart';
import 'package:circle_mart_app/domain/auth/entity/login_entity.dart';

class LoginModel extends LoginEntity {
  LoginModel({
    super.user,
    super.token,
    required super.message,
    required super.code,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return LoginModel(
      user: data != null
          ? UserModel.fromJson(data['user'])
          : null,
      token: data != null ? data['auth']['token'] : null,
      message: json['message'] ?? '',
      code: json['code'],
    );
  }
}