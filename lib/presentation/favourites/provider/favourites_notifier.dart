import 'package:circle_mart_app/core/app_provider.dart';
import 'package:circle_mart_app/data/favourites/data_source/favourites_remote_data_source.dart';
import 'package:circle_mart_app/data/favourites/data_source/favourites_remote_data_source_impl.dart';
import 'package:circle_mart_app/data/favourites/repository/favourites_repo_impl.dart';
import 'package:circle_mart_app/domain/favourites/repository/favourites_repo.dart';
import 'package:circle_mart_app/domain/favourites/use_case/get_favourites_use_case.dart';
import 'package:circle_mart_app/domain/favourites/use_case/toggle_favourites_use_case.dart';
import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavouritesNotifier extends AsyncNotifier<List<ProductEntity>>{
  @override
  Future<List<ProductEntity>> build() async{
    final result = await ref.read(getFavouritesUseCaseProvider).call();
    return result.data;
  }

  Future<void> toggle(ProductEntity product)async {
    await ref.read(toggleFavouritesUseCaseProvider).call(productId: product.id);
    final List<ProductEntity> products = [...state.value??[]];
    final exists = products.any((e) => e.id == product.id);

    if (exists) {
        products.removeWhere((e) => e.id == product.id);
    } else {
      products.add(product);
    }
    state = AsyncData(products);
  }
}

final favouritesDataSourceProvider = Provider<FavouriteRemoteDataSource>((ref){
  return FavouritesRemoteDataSourceImpl(ref.watch(dioProvider));
});
final favouritesRepoProvider = Provider<FavouritesRepo>((ref){
  return FavouritesRepositoryImpl(ref.watch(favouritesDataSourceProvider));
});
final getFavouritesUseCaseProvider = Provider<GetFavouritesUseCase>((ref){
  return GetFavouritesUseCase(ref.watch(favouritesRepoProvider));
});
final toggleFavouritesUseCaseProvider = Provider<ToggleFavouritesUseCase>((ref){
  return ToggleFavouritesUseCase(ref.watch(favouritesRepoProvider));
});