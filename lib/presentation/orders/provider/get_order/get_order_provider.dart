import 'package:circle_mart_app/domain/orders/entities/get_orders/get_order_response_entity.dart';
import 'package:circle_mart_app/presentation/orders/provider/get_order/get_order_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getOrdersProvider = AsyncNotifierProvider<GetOrderNotifier,GetOrdersResponseEntity?>(
  GetOrderNotifier.new
);