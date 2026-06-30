import 'package:circle_mart_app/data/cart/data_source/cart_local_data_source.dart';
import 'package:circle_mart_app/data/cart/model/cart_model.dart';
import 'package:hive/hive.dart';
import 'package:synchronized/synchronized.dart';

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final Box<CartModel> cartBox;
  final Lock _lock = Lock();

  CartLocalDataSourceImpl(this.cartBox);

  @override
  Future<List<CartModel>> getCart() async {
    return _lock.synchronized(() async {
      return cartBox.values.toList();
    });
  }

  @override
  Future<void> addToCart(
      CartModel item,
      ) {
    return _lock.synchronized(() async {
      await cartBox.put(
        item.product.id,
        item,
      );
    });
  }

  @override
  Future<void> removeFromCart(int productId) {
    return _lock.synchronized(() async {
      await cartBox.delete(productId);
    });
  }
  @override
  Future<void> increaseQuantity(int productId) async {
    final item = cartBox.get(productId);

    if (item == null) return;

    final updatedItem = item.copyWith(
      quantity: item.quantity + 1,
    );

    await cartBox.put(productId, updatedItem);
  }
  @override
  Future<void> decreaseQuantity(int productId) async {
    await _lock.synchronized(() async {
      final item = cartBox.get(productId);

      if (item == null) return;

      if (item.quantity > 1) {
        final updatedItem = item.copyWith(quantity: item.quantity - 1);

        await cartBox.put(productId, updatedItem);
      }
    });
  }
  @override
  Future<void> clearCart() {
    return _lock.synchronized(() async {
      await cartBox.clear();
    });
  }

}
