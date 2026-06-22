
import 'package:circle_mart_app/domain/cart/repository/cart_repo.dart';

class RemoveFromCartUseCase {
  final CartRepository repo;

  RemoveFromCartUseCase(this.repo);

  Future<void> call(int productId) async {
    await repo.removeFromCart(productId);
  }
}
