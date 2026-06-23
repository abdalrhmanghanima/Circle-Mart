import 'package:circle_mart_app/presentation/home/tabs/home/providers/latest_products/latest_products_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../domain/home/products/entity/product_entity.dart';

final latestProductsProvider =
AsyncNotifierProvider<LatestProductsNotifier, List<ProductEntity>>(
  LatestProductsNotifier.new,
);