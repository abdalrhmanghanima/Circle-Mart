import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';
import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';

class UpdateProfileUseCase {
  final AuthRepo authRepo;

  UpdateProfileUseCase(this.authRepo);

  Future<RegisterEntity> call({
    required String firstName,
    required String lastName,
    String? imagePath,
  }) {
    return authRepo.updateProfile(
      firstName: firstName,
      lastName: lastName,
      imagePath: imagePath,
    );
  }
}