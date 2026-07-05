import 'package:circle_mart_app/domain/orders/entities/cancel_order/cancel_order_response_entity.dart';
import 'package:circle_mart_app/domain/orders/repository/order_repo.dart';

class CancelOrderUseCase {
  final OrderRepo repo;

  CancelOrderUseCase(this.repo);

  Future<CancelOrderResponseEntity> call({
    required int orderId,
  }) {
    return repo.cancelOrder(
      orderId: orderId,
    );
  }
}