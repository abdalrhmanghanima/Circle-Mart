import 'package:circle_mart_app/domain/auth/entity/city_response_entity.dart';
import 'package:circle_mart_app/domain/auth/entity/login_entity.dart';
import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';

abstract class AuthRepo{
  Future<RegisterEntity> register({
    required String firstName,
    required String lastName,
    required String phoneCode,
    required String phone,
    required int cityId,
    String? invitationCode,
    String? imagePath,
  });
  Future<LoginEntity> login({
    required String phoneCode,
    required String phone,
  });
  Future<CitiesResponseEntity> getCities();

}