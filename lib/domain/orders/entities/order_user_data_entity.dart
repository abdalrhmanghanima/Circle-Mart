import 'package:circle_mart_app/domain/orders/entities/order_city_entity.dart';

class OrderUserDataEntity {
  final int id;
  final String firstName;
  final String lastName;
  final String phoneCode;
  final String phone;
  final String image;
  final int points;
  final String invitationCode;
  final int cityId;
  final OrderCityEntity city;

  const OrderUserDataEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phoneCode,
    required this.phone,
    required this.image,
    required this.points,
    required this.invitationCode,
    required this.cityId,
    required this.city,
  });
}