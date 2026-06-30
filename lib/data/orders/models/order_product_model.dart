import 'package:circle_mart_app/data/orders/models/order_category_model.dart';
import 'package:circle_mart_app/data/orders/models/order_sub_category_model.dart';
import 'package:circle_mart_app/domain/orders/entities/order_product_entity.dart';

class OrderProductModel extends OrderProductEntity {
  const OrderProductModel({
    required super.id,
    required super.title,
    required super.image,
    required super.categoryId,
    required super.category,
    required super.subCategoryId,
    required super.subCategory,
    required super.details,
    required super.salesLimit,
    required super.price,
    required super.unit,
    required super.weightUnit,
    required super.priceWeightUnit,
    required super.isOffer,
    required super.isActive,
    required super.offerType,
    required super.offerValue,
    required super.offerStartDate,
    required super.offerEndDate,
    required super.oldPrice,
    required super.isFavorite,
  });

  factory OrderProductModel.fromJson(Map<String, dynamic> json) {
    return OrderProductModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      categoryId: (json['category_id'] as num?)?.toInt() ?? 0,
      category: OrderCategoryModel.fromJson(json['category'] ?? {}),
      subCategoryId: (json['sub_category_id'] as num?)?.toInt() ?? 0,
      subCategory:
      OrderSubCategoryModel.fromJson(json['sub_category'] ?? {}),
      details: json['details'] ?? '',
      salesLimit: (json['sales_limit'] as num?)?.toInt() ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      unit: json['unit'] ?? '',
      weightUnit: (json['weight_unit'] as num?)?.toDouble() ?? 0.0,
      priceWeightUnit:
      (json['price_weight_unit'] as num?)?.toDouble() ?? 0.0,
      isOffer: json['is_offer'] ?? false,
      isActive: (json['is_active'] as num?)?.toInt() ?? 0,
      offerType: json['offer_type'],
      offerValue: (json['offer_value'] as num?)?.toDouble() ?? 0.0,
      offerStartDate: json['offer_start_date'] ?? '',
      offerEndDate: json['offer_end_date'] ?? '',
      oldPrice: (json['old_price'] as num?)?.toDouble() ?? 0.0,
      isFavorite: json['is_favorite'] ?? false,
    );
  }
}