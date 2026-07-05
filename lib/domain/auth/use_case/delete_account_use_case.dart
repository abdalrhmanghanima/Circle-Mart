import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';

class DeleteAccountUseCase {
  final AuthRepo repository;

  DeleteAccountUseCase(this.repository);

  Future<void> call() {
    return repository.deleteAccount();
  }
}