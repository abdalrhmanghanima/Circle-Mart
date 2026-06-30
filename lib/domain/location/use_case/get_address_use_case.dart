import 'package:circle_mart_app/domain/location/entity/location_entity.dart';
import 'package:circle_mart_app/domain/location/repository/location_repository.dart';

class GetAddressUseCase {

  final LocationRepository repository;

  GetAddressUseCase(this.repository);

  Future<LocationEntity> call({
    required double lat,
    required double lng,
  }) {
    return repository.getAddressFromLatLng(
      lat: lat,
      lng: lng,
    );
  }
}