import 'package:circle_mart_app/domain/orders/entities/order_detail_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/order_user_entity.dart';
class OrderEntity {
  final int id;
  final int userId;
  final OrderUserEntity user;
  final String? driverCancelReason;
  final String address;
  final String? addressDetails;
  final double latitude;
  final double longitude;
  final String status;
  final bool isCollected;
  final String payType;
  final bool isPaid;
  final bool isPoints;
  final int pointsCount;
  final num pointsValue;
  final int driverId;
  final double driverCost;
  final double netTotal;
  final double taxValue;
  final double deliveryPrice;
  final double grandTotal;
  final String? notes;
  final String createdAt;
  final String date;
  final String time;
  final List<OrderDetailEntity> details;
  const OrderEntity({
    required this.id,
    required this.userId,
    required this.user,
    required this.driverCancelReason,
    required this.address,
    required this.addressDetails,
    required this.latitude,
    required this.longitude,
    required this.status,
    required this.isCollected,
    required this.payType,
    required this.isPaid,
    required this.isPoints,
    required this.pointsCount,
    required this.pointsValue,
    required this.driverId,
    required this.driverCost,
    required this.netTotal,
    required this.taxValue,
    required this.deliveryPrice,
    required this.grandTotal,
    required this.notes,
    required this.createdAt,
    required this.date,
    required this.time,
    required this.details,
  });
}