import 'package:circle_mart_app/domain/orders/entities/order_category_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/order_sub_category_entity.dart';

class OrderProductEntity {
  final int id;
  final String title;
  final String image;

  final int categoryId;
  final OrderCategoryEntity category;

  final int subCategoryId;
  final OrderSubCategoryEntity subCategory;

  final String details;

  final int salesLimit;

  final double price;

  final String unit;

  final double weightUnit;

  final double priceWeightUnit;

  final bool isOffer;

  final int isActive;

  final String? offerType;

  final double offerValue;

  final String offerStartDate;

  final String offerEndDate;

  final double oldPrice;

  final bool isFavorite;

  const OrderProductEntity({
    required this.id,
    required this.title,
    required this.image,
    required this.categoryId,
    required this.category,
    required this.subCategoryId,
    required this.subCategory,
    required this.details,
    required this.salesLimit,
    required this.price,
    required this.unit,
    required this.weightUnit,
    required this.priceWeightUnit,
    required this.isOffer,
    required this.isActive,
    required this.offerType,
    required this.offerValue,
    required this.offerStartDate,
    required this.offerEndDate,
    required this.oldPrice,
    required this.isFavorite,
  });
}