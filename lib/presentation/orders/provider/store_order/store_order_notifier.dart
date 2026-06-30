import 'package:circle_mart_app/core/app_provider.dart';
import 'package:circle_mart_app/data/orders/data_source/orders_remote_data_source.dart';
import 'package:circle_mart_app/data/orders/data_source/orders_remote_data_source_impl.dart';
import 'package:circle_mart_app/data/orders/repository/order_repo_impl.dart';
import 'package:circle_mart_app/domain/orders/entities/create_order_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/order_entity.dart';
import 'package:circle_mart_app/domain/orders/repository/order_repo.dart';
import 'package:circle_mart_app/domain/orders/use_case/store_order_use_case.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class StoreOrderNotifier extends AsyncNotifier<OrderEntity?> {
  @override
  Future<OrderEntity?> build() async {
    return null;
  }

  Future<OrderEntity?> storeOrder(CreateOrderEntity orderEntity) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      return await ref.read(storeOrderUseCaseProvider).call(orderEntity);
    });
    debugPrint(result.toString());
    state = result;
    return result.value;
  }
}

final orderDataSourceProvider = Provider<OrderRemoteDataSource>((ref) {
  return OrderRemoteDataSourceImpl(ref.watch(dioProvider));
});
final orderRepoProvider = Provider<OrderRepo>((ref) {
  return OrderRepoImpl(ref.watch(orderDataSourceProvider));
});
final storeOrderUseCaseProvider = Provider<StoreOrderUseCase>((ref) {
  return StoreOrderUseCase(ref.watch(orderRepoProvider));
});
