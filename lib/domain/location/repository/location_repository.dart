import 'package:circle_mart_app/domain/location/entity/location_entity.dart';

abstract class LocationRepository {
  Future<LocationEntity> getAddressFromLatLng({
    required double lat,
    required double lng,
  });

  Future<LocationEntity> getCurrentLocation();
}