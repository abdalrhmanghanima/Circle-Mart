import 'package:circle_mart_app/domain/orders/entities/order_category_entity.dart';

import 'order_sub_category_model.dart';

class OrderCategoryModel extends OrderCategoryEntity {
  const OrderCategoryModel({
    required super.id,
    required super.image,
    required super.title,
    required super.subCategories,
    required super.createdAt,
  });

  factory OrderCategoryModel.fromJson(Map<String, dynamic> json) {
    return OrderCategoryModel(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      title: json['title'] ?? '',
      subCategories: (json['sub_categories'] as List? ?? [])
          .map((e) => OrderSubCategoryModel.fromJson(e))
          .toList(),
      createdAt: json['created_at'] ?? '',
    );
  }
}