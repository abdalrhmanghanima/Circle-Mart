import 'package:circle_mart_app/data/categories/model/category_model.dart';

import '../../../../domain/home/products/entity/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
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
    super.offerType,
    required super.offerValue,
    required super.offerStartDate,
    required super.offerEndDate,
    required super.oldPrice,
    required super.isFavorite,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      categoryId: json['category_id'],
      category: CategoryModel.fromJson(json['category']),
      subCategoryId: json['sub_category_id'],
      subCategory: CategoryModel.fromJson(json['sub_category']),
      details: json['details'],
      salesLimit: json['sales_limit'],
      price: (json['price'] as num).toDouble(),
      unit: json['unit'],
      weightUnit: json['weight_unit'],
      priceWeightUnit:
      (json['price_weight_unit'] as num).toDouble(),
      isOffer: json['is_offer'],
      isActive: json['is_active'],
      offerType: json['offer_type'],
      offerValue: (json['offer_value'] as num).toDouble(),
      offerStartDate: json['offer_start_date'],
      offerEndDate: json['offer_end_date'],
      oldPrice: (json['old_price'] as num).toDouble(),
      isFavorite: json['is_favorite'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'image': image,
      'category_id': categoryId,
      'sub_category_id': subCategoryId,
      'details': details,
      'sales_limit': salesLimit,
      'price': price,
      'unit': unit,
      'weight_unit': weightUnit,
      'price_weight_unit': priceWeightUnit,
      'is_offer': isOffer,
      'is_active': isActive,
      'offer_type': offerType,
      'offer_value': offerValue,
      'offer_start_date': offerStartDate,
      'offer_end_date': offerEndDate,
      'old_price': oldPrice,
      'is_favorite': isFavorite,
    };
  }

  factory ProductModel.fromEntity(ProductEntity entity) {
    return ProductModel(
      id: entity.id,
      title: entity.title,
      image: entity.image,
      categoryId: entity.categoryId,
      category: entity.category as CategoryModel,
      subCategoryId: entity.subCategoryId,
      subCategory: entity.subCategory as CategoryModel,
      details: entity.details,
      salesLimit: entity.salesLimit,
      price: entity.price,
      unit: entity.unit,
      weightUnit: entity.weightUnit,
      priceWeightUnit: entity.priceWeightUnit,
      isOffer: entity.isOffer,
      isActive: entity.isActive,
      offerType: entity.offerType,
      offerValue: entity.offerValue,
      offerStartDate: entity.offerStartDate,
      offerEndDate: entity.offerEndDate,
      oldPrice: entity.oldPrice,
      isFavorite: entity.isFavorite,
    );
  }

  ProductEntity toEntity() => this;
}