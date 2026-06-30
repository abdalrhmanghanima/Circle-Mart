import 'package:circle_mart_app/core/constants/pref_keys.dart';
import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/data/auth/data_source/auth_remote_data_source.dart';
import 'package:circle_mart_app/domain/auth/entity/city_response_entity.dart';
import 'package:circle_mart_app/domain/auth/entity/login_entity.dart';
import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';
import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource dataSource;
  AuthRepoImpl(this.dataSource);
  @override
  Future<RegisterEntity> register({
    required String firstName,
    required String lastName,
    required String phoneCode,
    required String phone,
    required int cityId,
    String? invitationCode,
    String? imagePath,
  }) async {
    final model = await dataSource.register(
      firstName: firstName,
      lastName: lastName,
      phoneCode: phoneCode,
      phone: phone,
      cityId: cityId,
      invitationCode: invitationCode,
      imagePath: imagePath,
    );
    await PrefHelper.setString(
      PrefKeys.token,
      model.auth.token,
    );

    return model.toEntity();
  }
  @override
  Future<LoginEntity> login({required String phoneCode, required String phone}) async{
    final model = await dataSource.login(phoneCode: phoneCode, phone: phone);
    if (model.token != null) {
      await PrefHelper.setString(
        PrefKeys.token,
        model.token!,
      );
    }
    return model;
  }
  @override
  Future<void> sendOtp({required String phone, required void Function(String verificationId) onCodeSent}){
     return dataSource.sendOtp(phone: phone, onCodeSent: onCodeSent);
  }
  @override
  Future<void> verifyOtp({required String verificationId, required String code}) {
    return dataSource.verifyOtp(verificationId: verificationId, code: code);

  }
  @override
  Future<CitiesResponseEntity> getCities() async{
    final model= await dataSource.getCities();
    return model;
  }
}
