import 'package:circle_mart_app/domain/orders/entities/create_order_details_entity.dart';

class CreateOrderEntity {
  final String address;
  final int delivery;
  final double latitude;
  final double longitude;
  final String? notes;
  final String payType;
  final double netTotal;
  final double driverCost;
  final bool isPoints;
  final double taxValue;
  final double grandTotal;
  final List<CreateOrderDetailsEntity> details;

  const CreateOrderEntity({
    required this.address,
    required this.delivery,
    required this.latitude,
    required this.longitude,
    this.notes,
    required this.payType,
    required this.netTotal,
    required this.driverCost,
    required this.isPoints,
    required this.taxValue,
    required this.grandTotal,
    required this.details,
  });
}