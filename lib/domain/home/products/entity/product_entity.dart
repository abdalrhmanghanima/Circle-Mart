import '../../../categories/entity/categories_entity.dart';

class ProductEntity {
  final int id;
  final String title;
  final String image;
  final int categoryId;
  final CategoryEntity category;
  final int subCategoryId;
  final CategoryEntity subCategory;
  final String details;
  final int salesLimit;
  final double price;
  final String unit;
  final int weightUnit;
  final double priceWeightUnit;
  final bool isOffer;
  final int isActive;
  final String? offerType;
  final double offerValue;
  final String offerStartDate;
  final String offerEndDate;
  final double oldPrice;
  final bool isFavorite;

  const ProductEntity({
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
    this.offerType,
    required this.offerValue,
    required this.offerStartDate,
    required this.offerEndDate,
    required this.oldPrice,
    required this.isFavorite,
  });
}