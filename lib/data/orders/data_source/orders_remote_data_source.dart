import 'package:circle_mart_app/data/orders/models/create_order_model.dart';
import 'package:circle_mart_app/data/orders/models/get_orders/get_order_response_model.dart';
import 'package:circle_mart_app/data/orders/models/order_response_model.dart';

abstract class OrderRemoteDataSource{
  Future<OrderResponseModel> storeOrder(CreateOrderModel createOrderModel);
  Future<GetOrdersResponseModel> getOrders({required String type});
}