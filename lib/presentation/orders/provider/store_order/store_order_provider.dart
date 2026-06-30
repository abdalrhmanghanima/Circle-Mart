import 'package:circle_mart_app/domain/orders/entities/order_entity.dart';
import 'package:circle_mart_app/presentation/orders/provider/store_order/store_order_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final storeOrderProvider = AsyncNotifierProvider<StoreOrderNotifier,OrderEntity?>(
  StoreOrderNotifier.new
);