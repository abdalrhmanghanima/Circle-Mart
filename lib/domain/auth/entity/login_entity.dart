import 'package:circle_mart_app/domain/auth/entity/user_entity.dart';

class LoginEntity {
  final UserEntity? user;
  final String? token;
  final String message;
  final int code;

  LoginEntity({
    this.user,
    this.token,
    required this.message,
    required this.code,
  });
}