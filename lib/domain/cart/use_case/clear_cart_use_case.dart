import 'package:circle_mart_app/domain/cart/repository/cart_repo.dart';

class ClearCartUseCase{
  final CartRepository cartRepository;
  ClearCartUseCase(this.cartRepository);
  Future<void> call()async{
    return await cartRepository.clearCart();
  }
}