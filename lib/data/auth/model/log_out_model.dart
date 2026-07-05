import 'package:circle_mart_app/domain/auth/entity/log_out_entity.dart';

class LogoutModel extends LogoutEntity {
  const LogoutModel({
    required super.message,
    required super.code,
  });

  factory LogoutModel.fromJson(Map<String, dynamic> json) {
    return LogoutModel(
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }
}