import 'package:circle_mart_app/domain/auth/entity/city_entity.dart';

class CityModel extends CityEntity {
  const CityModel({
    required super.id,
    required super.title,
    required super.deliveryCost,
    required super.regionId,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      deliveryCost: json['delivery_cost'] ?? 0,
      regionId: json['region_id'] ?? 0,
    );
  }

  factory CityModel.fromEntity(CityEntity entity) {
    return CityModel(
      id: entity.id,
      title: entity.title,
      deliveryCost: entity.deliveryCost,
      regionId: entity.regionId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'delivery_cost': deliveryCost,
      'region_id': regionId,
    };
  }
}