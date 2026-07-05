import 'package:circle_mart_app/domain/orders/entities/cancel_order/cancel_order_response_entity.dart';
class CancelOrderResponseModel extends CancelOrderResponseEntity {
  const CancelOrderResponseModel({
    required super.message,
    required super.code,
  });

  factory CancelOrderResponseModel.fromJson(Map<String, dynamic> json) {
    return CancelOrderResponseModel(
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }
}