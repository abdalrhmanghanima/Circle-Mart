import 'dart:async';
import 'package:circle_mart_app/data/cart/data_source/cart_local_data_source.dart';
import 'package:circle_mart_app/data/cart/data_source/cart_local_data_source_impl.dart';
import 'package:circle_mart_app/data/cart/model/cart_model.dart';
import 'package:circle_mart_app/data/cart/repository/cart_repo_impl.dart';
import 'package:circle_mart_app/domain/cart/entity/cart_entity.dart';
import 'package:circle_mart_app/domain/cart/repository/cart_repo.dart';
import 'package:circle_mart_app/domain/cart/use_case/add_to_cart_use_case.dart';
import 'package:circle_mart_app/domain/cart/use_case/clear_cart_use_case.dart';
import 'package:circle_mart_app/domain/cart/use_case/decrease_quantity_use_case.dart';
import 'package:circle_mart_app/domain/cart/use_case/get_cart_use_case.dart';
import 'package:circle_mart_app/domain/cart/use_case/increase_quantity_use_case.dart';
import 'package:circle_mart_app/domain/cart/use_case/remove_from_cart_use_case.dart';
import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

class CartNotifier extends AsyncNotifier<List<CartEntity>> {
  @override
  Future<List<CartEntity>> build() async {
    return getLocalCart();
  }

  Future<List<CartEntity>> getLocalCart() async {
    final useCase = ref.read(getCartUseCaseProvider);
    return await useCase();
  }

  Future<void> updateLocalState() async {
    final items = await getLocalCart();
    state = AsyncData(items);
  }

  int getQuantity(int productId) {
    final items = state.value ?? [];

    final index = items.indexWhere((e) => e.product.id == productId);

    if (index == -1) {
      return 1;
    }

    return items[index].quantity;
  }

  Future<void> addToCart(
      ProductEntity product, {
        int quantity = 1,
      }) async {
    try {
      final useCase = ref.read(
        addToCartUseCaseProvider,
      );

      await useCase(
        product,
        quantity: quantity,
      );

      await updateLocalState();
    } catch (e, stack) {
      state = AsyncError(
        e,
        stack,
      );
    }
  }


  Future<void> remove(int productId) async {
    try {
      final useCase = ref.read(removeFromCartUseCaseProvider);

      await useCase(productId);

      await updateLocalState();
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  bool isInCart(ProductEntity product) {
    final items = state.value ?? [];

    return items.any((e) => e.product.id == product.id);
  }

  Future<void> increaseQuantity(ProductEntity product) async {
    try {
      final useCase = ref.read(increaseQuantityUseCaseProvider);
      await useCase(product.id);
      await updateLocalState();
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  Future<void> decreaseQuantity(ProductEntity product) async {
    try {
      final useCase = ref.read(decreaseQuantityUseCaseProvider);

      await useCase(product.id);

      await updateLocalState();
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
  Future<void> clearCart() async {
    try {
      final useCase = ref.read(clearCartUseCaseProvider);

      await useCase();

      await updateLocalState();
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}

final cartLocalDataSourceProvider = Provider<CartLocalDataSource>((ref) {
  return CartLocalDataSourceImpl(Hive.box<CartModel>('cartBox'));
});

final cartRepoProvider = Provider<CartRepository>((ref) {
  return CartRepositoryImpl(ref.read(cartLocalDataSourceProvider));
});

final getCartUseCaseProvider = Provider<GetCartUseCase>((ref) {
  return GetCartUseCase(ref.read(cartRepoProvider));
});

final addToCartUseCaseProvider = Provider<AddToCartUseCase>((ref) {
  return AddToCartUseCase(ref.read(cartRepoProvider));
});

final removeFromCartUseCaseProvider = Provider<RemoveFromCartUseCase>((ref) {
  return RemoveFromCartUseCase(ref.read(cartRepoProvider));
});

final decreaseQuantityUseCaseProvider = Provider<DecreaseQuantityUseCase>((
  ref,
) {
  return DecreaseQuantityUseCase(ref.read(cartRepoProvider));
});
final increaseQuantityUseCaseProvider = Provider<IncreaseQuantityUseCase>((
    ref,
    ) {
  return IncreaseQuantityUseCase(ref.read(cartRepoProvider));
});
final clearCartUseCaseProvider = Provider<ClearCartUseCase>((
    ref,
    ) {
  return ClearCartUseCase(ref.read(cartRepoProvider));
});
