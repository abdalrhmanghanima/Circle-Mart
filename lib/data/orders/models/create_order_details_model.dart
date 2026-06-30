import 'package:circle_mart_app/domain/orders/entities/create_order_details_entity.dart';

class CreateOrderDetailsModel extends CreateOrderDetailsEntity {
  const CreateOrderDetailsModel({
    required super.productId,
    required super.qty,
    required super.netCost,
  });

  Map<String, dynamic> toJson() {
    return {
      "product_id": productId,
      "qty": qty,
      "net_cost": netCost,
    };
  }
  factory CreateOrderDetailsModel.fromEntity(
      CreateOrderDetailsEntity entity) {
    return CreateOrderDetailsModel(
      productId: entity.productId,
      qty: entity.qty,
      netCost: entity.netCost,
    );
  }
}