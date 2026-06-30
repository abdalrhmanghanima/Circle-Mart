import 'package:circle_mart_app/domain/orders/entities/order_sub_category_entity.dart';

class OrderCategoryEntity {
  final int id;
  final String image;
  final String title;
  final List<OrderSubCategoryEntity> subCategories;
  final String createdAt;

  const OrderCategoryEntity({
    required this.id,
    required this.image,
    required this.title,
    required this.subCategories,
    required this.createdAt,
  });
}