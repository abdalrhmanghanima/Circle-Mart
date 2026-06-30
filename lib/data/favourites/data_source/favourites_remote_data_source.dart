import 'package:circle_mart_app/data/favourites/model/favourites_response_model.dart';

abstract class FavouriteRemoteDataSource{
  Future<FavouriteResponseModel> getFavourites();
  Future<void> toggleFavourites({required int productId});
}