import 'package:circle_mart_app/domain/orders/entities/order_product_entity.dart';

class OrderDetailEntity {
  final int id;
  final int productId;
  final OrderProductEntity product;
  final int qty;
  final double netCost;
  final double total;

  const OrderDetailEntity({
    required this.id,
    required this.productId,
    required this.product,
    required this.qty,
    required this.netCost,
    required this.total,
  });
}