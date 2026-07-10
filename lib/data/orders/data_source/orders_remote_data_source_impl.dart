import 'package:circle_mart_app/core/app_url/app_url.dart';
import 'package:circle_mart_app/data/datasource/remote/dio/dio_client.dart';
import 'package:circle_mart_app/data/orders/data_source/orders_remote_data_source.dart';
import 'package:circle_mart_app/data/orders/models/cancel_order/cancel_order_response_model.dart';
import 'package:circle_mart_app/data/orders/models/create_order_model.dart';
import 'package:circle_mart_app/data/orders/models/get_orders/get_order_response_model.dart';
import 'package:circle_mart_app/data/orders/models/order_response_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final DioClient dioClient;
  OrderRemoteDataSourceImpl(this.dioClient);
  CancelToken? _ordersCancelToken;
  @override
  Future<OrderResponseModel> storeOrder(
    CreateOrderModel createOrderModel,
  ) async {
    final response = await dioClient.post(
      AppUrls.storeOrder,
      data: createOrderModel.toJson(),
    );
    debugPrint(response.data.toString());
    return OrderResponseModel.fromJson(response.data);
  }
  @override
  Future<GetOrdersResponseModel> getOrders({required String type}) async{
    if(_ordersCancelToken!=null&&!_ordersCancelToken!.isCancelled){
      _ordersCancelToken!.cancel();
      _ordersCancelToken =null;
    }
    _ordersCancelToken ??= CancelToken();
    try {
      final response = await dioClient.get(
        AppUrls.getOrder,
        queryParameters: {
          "type": type,
        },
        cancelToken: _ordersCancelToken,
      );
      _ordersCancelToken = null;
      return GetOrdersResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _ordersCancelToken = null;

      if (e.type == DioExceptionType.cancel) {
        rethrow;
      }
      rethrow;
    }
  }
  @override
  Future<CancelOrderResponseModel> cancelOrder({
    required int orderId,
  }) async {
    final response = await dioClient.delete(
      "${AppUrls.cancelOrder}/$orderId",
    );

    return CancelOrderResponseModel.fromJson(response.data);
  }
}
