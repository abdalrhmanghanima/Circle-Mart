import 'package:circle_mart_app/data/cart/data_source/cart_local_data_source.dart';
import 'package:circle_mart_app/data/cart/model/cart_model.dart';
import 'package:circle_mart_app/domain/cart/entity/cart_entity.dart';
import 'package:circle_mart_app/domain/cart/repository/cart_repo.dart';
import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl(this.localDataSource);

  @override
  Future<List<CartEntity>> getCart() async {
    final cartModels = await localDataSource.getCart();
    return cartModels.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> addToCart(
      ProductEntity product, {
        int quantity = 1,
      }) async {
    final cartEntity = CartEntity(
      product: product,
      quantity: quantity,
    );

    final cartModel =
    CartModel.fromEntity(
      cartEntity,
    );

    await localDataSource
        .addToCart(cartModel);
  }

  @override
  Future<void> removeFromCart(int productId) async {
    await localDataSource.removeFromCart(productId);
  }
  @override
  Future<void> increaseQuantity(int productId) async{
    await localDataSource.increaseQuantity(productId);
  }

  @override
  Future<void> decreaseQuantity(int productId) async {
    await localDataSource.decreaseQuantity(productId);
  }
  @override
  Future<void> clearCart() async{
    await localDataSource.clearCart();
  }

}
