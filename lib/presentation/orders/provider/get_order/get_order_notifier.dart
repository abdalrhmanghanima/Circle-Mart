import 'package:circle_mart_app/domain/orders/entities/get_orders/get_order_response_entity.dart';
import 'package:circle_mart_app/domain/orders/use_case/get_orders_use_case.dart';
import 'package:circle_mart_app/presentation/orders/provider/store_order/store_order_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetOrderNotifier extends AsyncNotifier<GetOrdersResponseEntity?>{

  @override
  Future<GetOrdersResponseEntity?> build()async {
    return ref.read(getOrdersUseCaseProvider).call(type: "new");
  }
  Future<GetOrdersResponseEntity?> getOrders({required String type})async{
    state = const AsyncLoading();
    final result =await AsyncValue.guard(()async{
      return await ref.read(getOrdersUseCaseProvider).call(type: type);
    });
    state = result;
    return result.value;

  }
}

final getOrdersUseCaseProvider = Provider<GetOrdersUseCase>((ref){
  return GetOrdersUseCase(ref.watch(orderRepoProvider));
});