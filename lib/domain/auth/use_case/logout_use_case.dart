import 'package:circle_mart_app/domain/auth/entity/log_out_entity.dart';
import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';

class LogoutUseCase {
  final AuthRepo repo;

  LogoutUseCase(this.repo);

  Future<LogoutEntity> call({
    required String firebaseToken,
  }) {
    return repo.logout(
      firebaseToken: firebaseToken,
    );
  }
}