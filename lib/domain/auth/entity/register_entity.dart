import 'package:circle_mart_app/domain/auth/entity/auth_entity.dart';
import 'package:circle_mart_app/domain/auth/entity/user_entity.dart';
class RegisterEntity {
  final UserEntity user;
  final AuthEntity auth;
  final String message;
  final int code;

  const RegisterEntity({
    required this.user,
    required this.auth,
    required this.message,
    required this.code,
  });
}