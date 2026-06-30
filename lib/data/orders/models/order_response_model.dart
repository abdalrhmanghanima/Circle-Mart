import 'package:circle_mart_app/data/orders/models/order_model.dart';
import 'package:circle_mart_app/domain/orders/entities/order_response_entity.dart';
class OrderResponseModel extends OrderResponseEntity {
  const OrderResponseModel({
    required super.data,
    required super.message,
    required super.code,
  });
  factory OrderResponseModel.fromJson(Map<String, dynamic> json) {
    return OrderResponseModel(
      data: json['data'] == null
          ? null
          : OrderModel.fromJson(json['data']),
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }
}