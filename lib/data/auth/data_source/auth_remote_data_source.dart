import 'package:circle_mart_app/data/auth/model/city_response_model.dart';
import 'package:circle_mart_app/data/auth/model/login_model.dart';
import 'package:circle_mart_app/data/auth/model/register_model.dart';

abstract class AuthRemoteDataSource {
  Future<RegisterModel> register({
    required String firstName,
    required String lastName,
    required String phoneCode,
    required String phone,
    required int cityId,
    String? invitationCode,
    String? imagePath,
  });
  Future<LoginModel> login({
    required String phoneCode,
    required String phone,
  });
  Future<CitiesResponseModel> getCities();
}
