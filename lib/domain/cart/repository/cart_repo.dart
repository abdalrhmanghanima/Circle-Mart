import 'package:circle_mart_app/domain/cart/entity/cart_entity.dart';
import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';
abstract class CartRepository {
  Future<List<CartEntity>> getCart();
  Future<void> addToCart(ProductEntity product, {int quantity = 1});
  Future<void> removeFromCart(int productId);
  Future<void> decreaseQuantity(int productId);
  Future<void> increaseQuantity(int productId);
  Future<void> clearCart();
}
