import 'package:circle_mart_app/data/orders/models/order_model.dart';
import 'package:circle_mart_app/domain/orders/entities/get_orders/get_order_response_entity.dart';
class GetOrdersResponseModel extends GetOrdersResponseEntity {
  GetOrdersResponseModel({
    required super.orders,
    required super.message,
    required super.code,
  });

  factory GetOrdersResponseModel.fromJson(Map<String, dynamic> json) {
    return GetOrdersResponseModel(
      orders: (json['data'] as List)
          .map((e) => OrderModel.fromJson(e))
          .toList(),
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }
}