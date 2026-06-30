import 'package:circle_mart_app/domain/favourites/entity/favourites_response_entity.dart';
import 'package:circle_mart_app/domain/favourites/repository/favourites_repo.dart';

class GetFavouritesUseCase{
  final FavouritesRepo favouritesRepo;
  GetFavouritesUseCase(this.favouritesRepo);
  Future<FavouriteResponseEntity> call(){
    return favouritesRepo.getFavourites();
  }
}