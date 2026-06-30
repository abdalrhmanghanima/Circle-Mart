import 'package:circle_mart_app/data/orders/models/order_user_data_model.dart';
import 'package:circle_mart_app/domain/orders/entities/order_user_entity.dart';

class OrderUserModel extends OrderUserEntity {
  const OrderUserModel({
    required super.user,
  });

  factory OrderUserModel.fromJson(Map<String, dynamic> json) {
    return OrderUserModel(
      user: OrderUserDataModel.fromJson(json['user'] ?? {}),
    );
  }
}