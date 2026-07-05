import 'package:circle_mart_app/domain/contact_us/entity/contact_us_response_entity.dart';
import 'package:circle_mart_app/domain/contact_us/repository/contact_us_repo.dart';

class ContactUsUseCase {
  final ContactUsRepo repo;

  ContactUsUseCase(this.repo);

  Future<ContactUsResponseEntity> call({
    required String name,
    required String email,
    required String subject,
    required String message,
    required String phone,
  }) {
    return repo.contactUs(
      name: name,
      email: email,
      subject: subject,
      message: message,
      phone: phone,
    );
  }
}