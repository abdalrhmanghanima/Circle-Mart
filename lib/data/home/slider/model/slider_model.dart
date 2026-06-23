
import 'package:circle_mart_app/domain/home/slider/entity/slider_entity.dart';

class SliderModel extends SliderEntity {
  const SliderModel({
    required super.id,
    required super.image,
    super.categoryId,
    super.subCategoryId,
  });

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
      id: json['id'],
      image: json['image'],
      categoryId: json['category_id'],
      subCategoryId: json['sub_category_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'category_id': categoryId,
      'sub_category_id': subCategoryId,
    };
  }

  factory SliderModel.fromEntity(SliderEntity entity) {
    return SliderModel(
      id: entity.id,
      image: entity.image,
      categoryId: entity.categoryId,
      subCategoryId: entity.subCategoryId,
    );
  }

  SliderEntity toEntity() => this;
}