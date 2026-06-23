import 'package:circle_mart_app/data/auth/model/city_model.dart';
import 'package:circle_mart_app/domain/auth/entity/city_response_entity.dart';

class CitiesResponseModel extends CitiesResponseEntity {
  const CitiesResponseModel({
    required super.data,
    required super.message,
    required super.code,
  });

  factory CitiesResponseModel.fromJson(
      Map<String, dynamic> json) {
    return CitiesResponseModel(
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => CityModel.fromJson(e))
          .toList(),
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data
          .map((e) => CityModel.fromEntity(e).toJson())
          .toList(),
      'message': message,
      'code': code,
    };
  }
}