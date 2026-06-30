import 'package:circle_mart_app/domain/favourites/repository/favourites_repo.dart';

class ToggleFavouritesUseCase {
  final FavouritesRepo favouritesRepo;
  ToggleFavouritesUseCase(this.favouritesRepo);
  Future<void> call({required int productId}) async {
    await favouritesRepo.toggleFavourites(productId: productId);
  }
}
