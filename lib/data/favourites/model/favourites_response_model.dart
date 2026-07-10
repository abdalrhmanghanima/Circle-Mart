import 'package:circle_mart_app/data/home/products/model/product_model.dart';
import 'package:circle_mart_app/domain/favourites/entity/favourites_response_entity.dart';
class FavouriteResponseModel extends FavouriteResponseEntity {
  FavouriteResponseModel({
    required super.data,
    required super.message,
    required super.code,
  });

  factory FavouriteResponseModel.fromJson(Map<String, dynamic> json) {
    return FavouriteResponseModel(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ProductModel.fromJson(e))
          .toList() ??
          [],
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }
}