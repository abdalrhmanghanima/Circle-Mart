import 'package:circle_mart_app/domain/auth/entity/city_response_entity.dart';
import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';

class GetCitiesUseCase {
  final AuthRepo authRepo;
  GetCitiesUseCase(this.authRepo);
  Future<CitiesResponseEntity> call() {
    return authRepo.getCities();
  }
}
