import 'package:circle_mart_app/domain/cart/entity/cart_entity.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cartProvider = AsyncNotifierProvider<CartNotifier, List<CartEntity>>(
  CartNotifier.new,
);

final productQuantityProvider =
StateProvider.autoDispose.family<int, int>(
      (ref, productId) => 1,
);