import 'package:circle_mart_app/data/cart/model/cart_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartModel>> getCart();
  Future<void> addToCart(CartModel item);
  Future<void> removeFromCart(int productId);
  Future<void> decreaseQuantity(int productId);
  Future<void> increaseQuantity(int productId);
  Future<void> clearCart();
}
