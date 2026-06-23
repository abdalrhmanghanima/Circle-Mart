import 'package:circle_mart_app/presentation/home/tabs/home/providers/products/products_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../domain/home/products/entity/product_entity.dart';

final productsProvider =
AsyncNotifierProvider<ProductsNotifier, List<ProductEntity>>(
  ProductsNotifier.new,
);

