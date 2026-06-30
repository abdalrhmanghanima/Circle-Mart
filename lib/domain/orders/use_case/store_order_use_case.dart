import 'package:circle_mart_app/domain/orders/entities/create_order_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/order_entity.dart';
import 'package:circle_mart_app/domain/orders/repository/order_repo.dart';

class StoreOrderUseCase {
  final OrderRepo orderRepo;
  StoreOrderUseCase(this.orderRepo);
  Future<OrderEntity> call(CreateOrderEntity createOrder) {
    return orderRepo.storeOrder(createOrder);
  }
}
