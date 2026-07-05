import 'package:circle_mart_app/domain/auth/entity/city_response_entity.dart';
import 'package:circle_mart_app/domain/auth/entity/log_out_entity.dart';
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
  Future<void> sendOtp({
    required String phone,
    required void Function(String verificationId) onCodeSent,
  });

  Future<void> verifyOtp({
    required String verificationId,
    required String code,
  });
  Future<CitiesResponseEntity> getCities();
  Future<RegisterEntity> updateProfile({
    required String firstName,
    required String lastName,
    String? imagePath,
  });
  Future<LogoutEntity> logout({
    required String firebaseToken,
  });
  Future<void> deleteAccount();

}