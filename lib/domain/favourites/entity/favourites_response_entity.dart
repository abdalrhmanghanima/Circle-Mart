import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';

class FavouriteResponseEntity {
  final List<ProductEntity> data;
  final String message;
  final int code;

  const FavouriteResponseEntity({
    required this.data,
    required this.message,
    required this.code,
  });
}