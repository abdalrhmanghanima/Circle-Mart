import 'package:circle_mart_app/domain/categories/entity/categories_entity.dart';
import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';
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
      name: entity.title,
      price: entity.price,
      image: entity.image,
    );
  }

  ProductEntity toProductEntity() {
    return ProductEntity(
      id: id,
      title: name,
      image: image,
      categoryId: 0,
      category: const CategoryEntity(
        id: 0,
        title: '',
        image: '',
        createdAt: '',
        subCategories: [],
      ),
      subCategoryId: 0,
      subCategory: const CategoryEntity(
        id: 0,
        title: '',
        image: '',
        createdAt: '',
        subCategories: [],
      ),
      details: '',
      salesLimit: 0,
      price: price,
      unit: '',
      weightUnit: 0,
      priceWeightUnit: price,
      isOffer: false,
      isActive: 1,
      offerType: null,
      offerValue: 0,
      offerStartDate: '',
      offerEndDate: '',
      oldPrice: price,
      isFavorite: false,
    );
  }
}