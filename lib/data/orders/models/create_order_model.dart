import 'package:circle_mart_app/data/orders/models/create_order_details_model.dart';
import 'package:circle_mart_app/domain/orders/entities/create_order_entity.dart';

class CreateOrderModel extends CreateOrderEntity {
  const CreateOrderModel({
    required super.address,
    required super.delivery,
    required super.latitude,
    required super.longitude,
    required super.notes,
    required super.payType,
    required super.netTotal,
    required super.driverCost,
    required super.isPoints,
    required super.taxValue,
    required super.grandTotal,
    required super.details,
  });

  Map<String, dynamic> toJson() {
    return {
      "address": address,
      "delivery": delivery,
      "latitude": latitude,
      "longitude": longitude,
      "notes": notes,
      "pay_type": payType,
      "net_total": netTotal,
      "driver_cost": driverCost,
      "is_points": isPoints,
      "tax_value": taxValue,
      "grand_total": grandTotal,
      "details": details
          .map((e) => (e as CreateOrderDetailsModel).toJson())
          .toList(),
    };
  }
  factory CreateOrderModel.fromEntity(CreateOrderEntity entity) {
    return CreateOrderModel(
      address: entity.address,
      delivery: entity.delivery,
      latitude: entity.latitude,
      longitude: entity.longitude,
      notes: entity.notes,
      payType: entity.payType,
      netTotal: entity.netTotal,
      driverCost: entity.driverCost,
      isPoints: entity.isPoints,
      taxValue: entity.taxValue,
      grandTotal: entity.grandTotal,
      details: entity.details
          .map((e) => CreateOrderDetailsModel.fromEntity(e))
          .toList(),
    );
  }
}