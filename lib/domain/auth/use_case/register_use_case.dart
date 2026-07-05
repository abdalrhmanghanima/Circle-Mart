import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';
import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';

class RegisterUseCase {
  final AuthRepo authRepo;
  RegisterUseCase(this.authRepo);
  Future<RegisterEntity> call({
    required String firstName,
    required String lastName,
    required String phoneCode,
    required String phone,
    required int cityId,
    String? invitationCode,
    String? imagePath,
  }) {
    return authRepo.register(
      firstName: firstName,
      lastName: lastName,
      phoneCode: phoneCode,
      phone: phone,
      cityId: cityId,
      invitationCode: invitationCode,
      imagePath: imagePath
    );
  }
}
