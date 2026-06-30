
import 'package:circle_mart_app/domain/cart/repository/cart_repo.dart';

class IncreaseQuantityUseCase {
  final CartRepository repo;

  IncreaseQuantityUseCase(this.repo);

  Future<void> call(int productId) async {
    await repo.increaseQuantity(productId);
  }
}
