
import 'package:circle_mart_app/domain/cart/entity/cart_entity.dart';
import 'package:circle_mart_app/domain/cart/repository/cart_repo.dart';

class GetCartUseCase {
  final CartRepository repo;

  GetCartUseCase(this.repo);

  Future<List<CartEntity>> call() async {
    return await repo.getCart();
  }
}
