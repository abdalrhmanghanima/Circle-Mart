import 'package:circle_mart_app/data/location/data_source/location_data_source.dart';
import 'package:circle_mart_app/data/location/model/location_model.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationDataSourceImpl implements LocationDataSource {
  @override
  Future<LocationModel> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Location service is disabled");
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("location permission denied");
      }
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permission denied forever");
    }
    final position = await Geolocator.getCurrentPosition();
    final placeMarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );
    final place = placeMarks.first;


    final city = place.subAdministrativeArea;
    final area = place.locality ?? "";

    final address = "$area, $city";
    return LocationModel(
      latitude: position.latitude,
      longitude: position.longitude,
      address: address,
    );
  }

  @override
  Future<LocationModel> reverseGeocode({
    required double lat,
    required double lng,
  }) async {
    final placeMarks = await placemarkFromCoordinates(lat, lng);
    final place = placeMarks.first;
    final city = place.subAdministrativeArea;
    final area = place.locality ?? "";

    final address = "$area, $city";
    return LocationModel(latitude: lat, longitude: lng, address: address);
  }
}
