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

    return model.toEntity();
  }
  @override
  Future<LoginEntity> login({required String phoneCode, required String phone}) async{
    final model = await dataSource.login(phoneCode: phoneCode, phone: phone);
    return model;
  }
  @override
  Future<CitiesResponseEntity> getCities() async{
    final model= await dataSource.getCities();
    return model;
  }
}
