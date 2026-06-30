import 'package:circle_mart_app/domain/orders/entities/get_orders/get_order_response_entity.dart';
import 'package:circle_mart_app/domain/orders/repository/order_repo.dart';

class GetOrdersUseCase {
  final OrderRepo orderRepo;
  GetOrdersUseCase(this.orderRepo);
  Future<GetOrdersResponseEntity> call({required String type}) {
    return orderRepo.getOrders(type: type);
  }
}