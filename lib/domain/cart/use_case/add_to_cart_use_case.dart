

import 'package:circle_mart_app/domain/cart/repository/cart_repo.dart';
import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';

class AddToCartUseCase {
  final CartRepository repo;

  AddToCartUseCase(this.repo);

  Future<void> call(ProductEntity product, {int quantity = 1}) async {
    await repo.addToCart(product, quantity: quantity);
  }
}
