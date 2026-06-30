import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';
import 'package:circle_mart_app/presentation/favourites/provider/favourites_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final favouritesProvider = AsyncNotifierProvider<FavouritesNotifier,List<ProductEntity>>(
  FavouritesNotifier.new
);