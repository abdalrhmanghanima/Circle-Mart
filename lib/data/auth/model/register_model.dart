import 'package:circle_mart_app/data/auth/model/auth_model.dart';
import 'package:circle_mart_app/data/auth/model/user_model.dart';
import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';

class RegisterModel {
  final UserModel user;
  final AuthModel auth;
  final String message;
  final int code;

  RegisterModel({
    required this.user,
    required this.auth,
    required this.message,
    required this.code,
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
        'user': user.toJson(),
        'auth': auth.toJson(),
      },
      'message': message,
      'code': code,
    };
  }
  RegisterEntity toEntity() {
    return RegisterEntity(
      user: user.toEntity(),
      auth: auth.toEntity(),
      message: message,
      code: code,
    );
  }
}