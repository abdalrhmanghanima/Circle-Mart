import 'package:circle_mart_app/domain/orders/entities/cancel_order/cancel_order_response_entity.dart';
import 'package:circle_mart_app/domain/orders/use_case/cancel_order_use_case.dart';
import 'package:circle_mart_app/presentation/orders/provider/store_order/store_order_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CancelOrderNotifier
    extends AsyncNotifier<CancelOrderResponseEntity?> {
  @override
  Future<CancelOrderResponseEntity?> build() async {
    return null;
  }

  Future<bool> cancelOrder({
    required int orderId,
  }) async {
    state = const AsyncLoading();

    final result = await AsyncValue.guard(
          () => ref.read(cancelOrderUseCaseProvider)(
        orderId: orderId,
      ),
    );

    state = result;

    return result.value?.code == 200;
  }
}
final cancelOrderUseCaseProvider =
Provider<CancelOrderUseCase>((ref) {
  return CancelOrderUseCase(
    ref.read(orderRepoProvider),
  );
});