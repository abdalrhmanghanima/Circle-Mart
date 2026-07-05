import 'package:circle_mart_app/data/auth/model/auth_model.dart';
import 'package:circle_mart_app/data/auth/model/user_model.dart';
import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';
class RegisterModel extends RegisterEntity {
  RegisterModel({
    required super.user,
    required super.auth,
    required super.message,
    required super.code,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      user: UserModel.fromJson(json['data']['user']),
      auth: AuthModel.fromJson(json['data']['auth']),
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': {
        'user': (user as UserModel).toJson(),
        'auth': (auth as AuthModel).toJson(),
      },
      'message': message,
      'code': code,
    };
  }
}