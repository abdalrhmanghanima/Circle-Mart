import 'package:circle_mart_app/domain/contact_us/entity/contact_us_response_entity.dart';

class ContactUsResponseModel extends ContactUsResponseEntity {
  const ContactUsResponseModel({
    required super.message,
    required super.code,
  });

  factory ContactUsResponseModel.fromJson(Map<String, dynamic> json) {
    return ContactUsResponseModel(
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }
}