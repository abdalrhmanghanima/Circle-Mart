import 'package:circle_mart_app/data/favourites/data_source/favourites_remote_data_source.dart';
import 'package:circle_mart_app/domain/favourites/entity/favourites_response_entity.dart';
import 'package:circle_mart_app/domain/favourites/repository/favourites_repo.dart';
class FavouritesRepositoryImpl implements FavouritesRepo {
  final FavouriteRemoteDataSource dataSource;
  FavouritesRepositoryImpl(this.dataSource);
  @override
    Future<FavouriteResponseEntity> getFavourites()async{
      return dataSource.getFavourites();
    }
  @override
  Future<void> toggleFavourites({required int productId}) async {
    await dataSource.toggleFavourites(productId: productId);
  }
}
