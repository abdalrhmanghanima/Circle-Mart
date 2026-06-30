import 'package:circle_mart_app/domain/orders/entities/order_entity.dart';
class GetOrdersResponseEntity {
  final List<OrderEntity> orders;
  final String message;
  final int code;

  const GetOrdersResponseEntity({
    required this.orders,
    required this.message,
    required this.code,
  });
}