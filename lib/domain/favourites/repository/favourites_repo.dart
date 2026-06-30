import 'package:circle_mart_app/domain/favourites/entity/favourites_response_entity.dart';
abstract class FavouritesRepo{
  Future<FavouriteResponseEntity> getFavourites();
  Future<void> toggleFavourites({required int productId});
}