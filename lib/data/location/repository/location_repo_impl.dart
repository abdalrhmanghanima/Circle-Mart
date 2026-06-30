import 'package:circle_mart_app/data/location/data_source/location_data_source.dart';
import 'package:circle_mart_app/domain/location/entity/location_entity.dart';
import 'package:circle_mart_app/domain/location/repository/location_repository.dart';

class LocationRepositoryImpl implements LocationRepository{
  final LocationDataSource dataSource;
  LocationRepositoryImpl(this.dataSource);
  @override
  Future<LocationEntity> getAddressFromLatLng({required double lat, required double lng}) {
    return dataSource.reverseGeocode(lat: lat, lng: lng);
  }
  @override
  Future<LocationEntity> getCurrentLocation() {
    return dataSource.getCurrentLocation();
  }
}