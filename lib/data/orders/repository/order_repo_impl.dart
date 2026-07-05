import 'package:circle_mart_app/data/orders/data_source/orders_remote_data_source.dart';
import 'package:circle_mart_app/data/orders/models/create_order_model.dart';
import 'package:circle_mart_app/domain/orders/entities/cancel_order/cancel_order_response_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/create_order_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/get_orders/get_order_response_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/order_entity.dart';
import 'package:circle_mart_app/domain/orders/repository/order_repo.dart';

class OrderRepoImpl implements OrderRepo {
  final OrderRemoteDataSource dataSource;
  OrderRepoImpl(this.dataSource);
  @override
  Future<OrderEntity> storeOrder(CreateOrderEntity createOrder) async {
    final response = await dataSource.storeOrder(
      CreateOrderModel.fromEntity(createOrder),
    );
    return response.data!;
  }

  @override
  Future<GetOrdersResponseEntity> getOrders({required String type}) {
    return dataSource.getOrders(type: type);
  }
  @override
  Future<CancelOrderResponseEntity> cancelOrder({
    required int orderId,
  }) {
    return dataSource.cancelOrder(
      orderId: orderId,
    );
  }
}
