import 'package:circle_mart_app/domain/orders/entities/order_sub_category_entity.dart';

class OrderSubCategoryModel extends OrderSubCategoryEntity {
  const OrderSubCategoryModel({
    required super.id,
    required super.image,
    required super.title,
    required super.subCategories,
    required super.createdAt,
  });

  factory OrderSubCategoryModel.fromJson(Map<String, dynamic> json) {
    return OrderSubCategoryModel(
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