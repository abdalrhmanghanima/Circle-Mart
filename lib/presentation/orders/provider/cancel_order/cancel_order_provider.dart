import 'package:circle_mart_app/domain/orders/entities/cancel_order/cancel_order_response_entity.dart';
import 'package:circle_mart_app/presentation/orders/provider/cancel_order/cancel_order_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cancelOrderProvider = AsyncNotifierProvider<
    CancelOrderNotifier,
    CancelOrderResponseEntity?>(
  CancelOrderNotifier.new,
);