import 'package:circle_mart_app/data/contact_us/data_source/contact_us_remote_data_source.dart';
import 'package:circle_mart_app/domain/contact_us/entity/contact_us_response_entity.dart';
import 'package:circle_mart_app/domain/contact_us/repository/contact_us_repo.dart';

class ContactUsRepoImpl implements ContactUsRepo {
  final ContactUsRemoteDataSource remoteDataSource;

  ContactUsRepoImpl(this.remoteDataSource);

  @override
  Future<ContactUsResponseEntity> contactUs({
    required String name,
    required String email,
    required String subject,
    required String message,
    required String phone,
  }) {
    return remoteDataSource.contactUs(
      name: name,
      email: email,
      subject: subject,
      message: message,
      phone: phone,
    );
  }
}