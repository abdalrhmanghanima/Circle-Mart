import 'package:circle_mart_app/domain/orders/entities/cancel_order/cancel_order_response_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/create_order_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/get_orders/get_order_response_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/order_entity.dart';

abstract class OrderRepo{
  Future<OrderEntity> storeOrder(CreateOrderEntity createOrder);
  Future<GetOrdersResponseEntity> getOrders({required String type});
  Future<CancelOrderResponseEntity> cancelOrder({
    required int orderId,
  });
}