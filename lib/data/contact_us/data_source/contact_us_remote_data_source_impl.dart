import 'package:circle_mart_app/core/app_url/app_url.dart';
import 'package:circle_mart_app/data/contact_us/data_source/contact_us_remote_data_source.dart';
import 'package:circle_mart_app/data/contact_us/model/contact_us_response_model.dart';
import 'package:circle_mart_app/data/datasource/remote/dio/dio_client.dart';
import 'package:dio/dio.dart';

class ContactUsRemoteDataSourceImpl
    implements ContactUsRemoteDataSource {
  final DioClient dioClient;

  ContactUsRemoteDataSourceImpl(this.dioClient);

  @override
  Future<ContactUsResponseModel> contactUs({
    required String name,
    required String email,
    required String subject,
    required String message,
    required String phone,
  }) async {
    final formData = FormData.fromMap({
      'name': name,
      'email': email,
      'subject': subject,
      'message': message,
      'phone': phone,
    });

    final response = await dioClient.post(
      AppUrls.contactUs,
      data: formData,
    );

    return ContactUsResponseModel.fromJson(response.data);
  }
}