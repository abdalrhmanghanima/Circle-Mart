import 'package:circle_mart_app/core/app_url/app_url.dart';
import 'package:circle_mart_app/data/auth/data_source/auth_remote_data_source.dart';
import 'package:circle_mart_app/data/auth/model/city_response_model.dart';
import 'package:circle_mart_app/data/auth/model/login_model.dart';
import 'package:circle_mart_app/data/auth/model/register_model.dart';
import 'package:circle_mart_app/data/datasource/remote/dio/dio_client.dart';
import 'package:dio/dio.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl(this.dioClient);
  @override
  Future<RegisterModel> register({
    required String firstName,
    required String lastName,
    required String phoneCode,
    required String phone,
    required int cityId,
    String? invitationCode,
    String? imagePath,
  }) async {
    final formData = FormData.fromMap({
      'first_name': firstName,
      'last_name': lastName,
      'phone_code': phoneCode,
      'phone': phone,
      'city_id': cityId,
      'invitation_code': invitationCode,
      if (imagePath != null) 'image': await MultipartFile.fromFile(imagePath),
    });

    final response = await dioClient.post(AppUrls.signUp, formData: formData);

    return RegisterModel.fromJson(response.data);
  }

  @override
  Future<LoginModel> login({
    required String phoneCode,
    required String phone,
  }) async {
    try {
      final formData = FormData.fromMap({
        'phone_code': phoneCode,
        'phone': phone,
      });
      final response = await dioClient.post(AppUrls.login, formData: formData);
      final login = LoginModel.fromJson(response.data);
        return login;

    } on DioException catch (e) {
      throw Exception(e.toString());
    }
  }
  @override
  Future<CitiesResponseModel> getCities() async{
    try {
      final response = await dioClient.get(AppUrls.cities);
      return CitiesResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    }catch (e){
      throw Exception(e.toString());
    }
  }
}
