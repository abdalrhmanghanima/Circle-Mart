import 'package:circle_mart_app/domain/auth/entity/login_entity.dart';
import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';

class LoginUseCase {
  final AuthRepo authRepo;
  LoginUseCase(this.authRepo);
  Future<LoginEntity> call({required String phoneCode, required String phone}) {
    return authRepo.login(phoneCode: phoneCode, phone: phone);
  }
}
