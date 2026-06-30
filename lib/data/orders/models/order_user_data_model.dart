

import 'package:circle_mart_app/data/orders/models/order_city_model.dart';
import 'package:circle_mart_app/domain/orders/entities/order_user_data_entity.dart';

class OrderUserDataModel extends OrderUserDataEntity {
  const OrderUserDataModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.phoneCode,
    required super.phone,
    required super.image,
    required super.points,
    required super.invitationCode,
    required super.cityId,
    required super.city,
  });

  factory OrderUserDataModel.fromJson(Map<String, dynamic> json) {
    return OrderUserDataModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      phoneCode: json['phone_code'] ?? '',
      phone: json['phone'] ?? '',
      image: json['image'] ?? '',
      points: (json['points'] as num?)?.toInt() ?? 0,
      invitationCode: json['invitation_code'] ?? '',
      cityId: (json['city_id'] as num?)?.toInt() ?? 0,
      city: OrderCityModel.fromJson(
        json['city'] as Map<String, dynamic>? ?? {},
      ),
    );
  }
}