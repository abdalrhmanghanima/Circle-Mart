import 'package:circle_mart_app/domain/orders/entities/order_city_entity.dart';

class OrderCityModel extends OrderCityEntity {
  const OrderCityModel({
    required super.id,
    required super.title,
    required super.deliveryCost,
    required super.regionId,
  });

  factory OrderCityModel.fromJson(Map<String, dynamic> json) {
    return OrderCityModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      deliveryCost: (json['delivery_cost'] ?? 0).toDouble(),
      regionId: json['region_id'] ?? 0,
    );
  }
}