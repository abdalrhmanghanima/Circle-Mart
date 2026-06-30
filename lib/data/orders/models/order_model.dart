import 'package:circle_mart_app/data/orders/models/order_detail_model.dart';
import 'package:circle_mart_app/data/orders/models/order_user_model.dart';
import 'package:circle_mart_app/domain/orders/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.userId,
    required super.user,
    required super.driverCancelReason,
    required super.address,
    required super.addressDetails,
    required super.latitude,
    required super.longitude,
    required super.status,
    required super.isCollected,
    required super.payType,
    required super.isPaid,
    required super.isPoints,
    required super.pointsCount,
    required super.pointsValue,
    required super.driverId,
    required super.driverCost,
    required super.netTotal,
    required super.taxValue,
    required super.deliveryPrice,
    required super.grandTotal,
    required super.notes,
    required super.createdAt,
    required super.date,
    required super.time,
    required super.details,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      userId: (json['user_id'] as num?)?.toInt() ?? 0,
      user: OrderUserModel.fromJson(json['user'] ?? {}),
      driverCancelReason: json['driver_cancel_reason'],
      address: json['address'] ?? '',
      addressDetails: json['address_details'],
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? '',
      isCollected: json['is_collected'] ?? false,
      payType: json['pay_type'] ?? '',
      isPaid: json['is_paid'] ?? false,
      isPoints: json['is_points'] ?? false,
      pointsCount: (json['points_count'] as num?)?.toInt() ?? 0,
      pointsValue: (json['points_value'] as num?)?.toDouble() ?? 0.0,
      driverId: (json['driver_id'] as num?)?.toInt() ?? 0,
      driverCost: (json['driver_cost'] as num?)?.toDouble() ?? 0.0,
      netTotal: (json['net_total'] as num?)?.toDouble() ?? 0.0,
      taxValue: (json['tax_value'] as num?)?.toDouble() ?? 0.0,
      deliveryPrice: (json['delivery_price'] as num?)?.toDouble() ?? 0.0,
      grandTotal: (json['grand_total'] as num?)?.toDouble() ?? 0.0,
      notes: json['notes'],
      createdAt: json['created_at'] ?? '',
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      details: (json['details'] as List? ?? [])
          .map((e) => OrderDetailModel.fromJson(e))
          .toList(),
    );
  }
}