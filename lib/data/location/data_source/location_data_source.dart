import 'package:circle_mart_app/data/location/model/location_model.dart';
abstract class LocationDataSource {

  Future<LocationModel> getCurrentLocation();

  Future<LocationModel> reverseGeocode({
    required double lat,
    required double lng,
  });

}