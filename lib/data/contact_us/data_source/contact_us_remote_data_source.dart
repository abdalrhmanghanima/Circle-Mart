import 'package:circle_mart_app/data/contact_us/model/contact_us_response_model.dart';

abstract class ContactUsRemoteDataSource {
  Future<ContactUsResponseModel> contactUs({
    required String name,
    required String email,
    required String subject,
    required String message,
    required String phone,
  });
}