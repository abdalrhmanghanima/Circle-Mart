import 'package:circle_mart_app/domain/orders/entities/order_entity.dart';

class OrderResponseEntity {
  final OrderEntity? data;
  final String message;
  final int code;

  const OrderResponseEntity({
    required this.data,
    required this.message,
    required this.code,
  });
}