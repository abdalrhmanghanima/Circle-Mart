import 'package:circle_mart_app/domain/home/entity/product/product_entity.dart';
import 'package:hive/hive.dart';

part 'cart_product_entity.g.dart';

@HiveType(typeId: 1)
class CartProductEntity {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final double price;

  @HiveField(3)
  final String image;

  CartProductEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });

  factory CartProductEntity.fromProductEntity(ProductEntity entity) {
    return CartProductEntity(
      id: entity.id,
      name: entity.name,
      price: entity.price,
      image: entity.image,
    );
  }

  ProductEntity toProductEntity() {
    return ProductEntity(
      id: id,
      name: name,
      image: image,
      price: price,
      categoryId: 0,
      subCategoryId: null,
      priceBeforeDisc: null,
      discount: null,
      description: null,
    );
  }
}