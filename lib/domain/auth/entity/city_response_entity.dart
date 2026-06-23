import 'package:circle_mart_app/domain/auth/entity/city_entity.dart';

class CitiesResponseEntity {
  final List<CityEntity> data;
  final String message;
  final int code;

  const CitiesResponseEntity({
    required this.data,
    required this.message,
    required this.code,
  });
}