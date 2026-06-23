import 'package:circle_mart_app/domain/auth/entity/auth_entity.dart';

class AuthModel {
  final String token;

  AuthModel({
    required this.token,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
    };
  }
  AuthEntity toEntity() {
    return AuthEntity(
      token: token,
    );
  }
}