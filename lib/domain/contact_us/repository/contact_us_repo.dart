import 'package:circle_mart_app/domain/contact_us/entity/contact_us_response_entity.dart';

abstract class ContactUsRepo {
  Future<ContactUsResponseEntity> contactUs({
    required String name,
    required String email,
    required String subject,
    required String message,
    required String phone,
  });
}