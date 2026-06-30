import 'package:circle_mart_app/domain/location/entity/location_entity.dart';
import 'package:circle_mart_app/domain/location/repository/location_repository.dart';

class GetCurrentLocationUseCase {

  final LocationRepository repository;

  GetCurrentLocationUseCase(this.repository);

  Future<LocationEntity> call() {
    return repository.getCurrentLocation();
  }
}