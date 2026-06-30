import 'package:circle_mart_app/data/orders/models/order_product_model.dart';
import 'package:circle_mart_app/domain/orders/entities/order_detail_entity.dart';

class OrderDetailModel extends OrderDetailEntity {
  const OrderDetailModel({
    required super.id,
    required super.productId,
    required super.product,
    required super.qty,
    required super.netCost,
    required super.total,
  });

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      productId: (json['product_id'] as num?)?.toInt() ?? 0,
      product: OrderProductModel.fromJson(
        json['product'] as Map<String, dynamic>? ?? {},
      ),
      qty: (json['qty'] as num?)?.toInt() ?? 0,
      netCost: (json['net_cost'] as num?)?.toDouble() ?? 0.0,
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
    );
  }
}