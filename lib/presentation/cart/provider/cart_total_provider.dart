import 'package:circle_mart_app/presentation/cart/provider/cart_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cartTotalProvider = Provider<double>((ref) {
  final cartItems = ref.watch(cartProvider).valueOrNull;

  if (cartItems == null) return 0;

  double total = 0;

  for (final item in cartItems) {
    total += item.product.price * item.quantity;
  }

  return total;
});
