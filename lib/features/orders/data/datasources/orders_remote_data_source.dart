import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/api_response.dart';
import 'package:first_clean/features/orders/data/models/new_order_model.dart';
import 'package:first_clean/features/orders/data/models/order_details_model.dart';
import 'package:first_clean/features/orders/data/models/order_receipt_model.dart';
import 'package:first_clean/features/orders/data/models/order_summary_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class OrdersRemoteDataSource {
  const OrdersRemoteDataSource(this._dio);

  final Dio _dio;

  Future<OrderReceiptModel> create(NewOrderModel order) async {
    final response = await _dio.post<Map<String, dynamic>>(
      Endpoints.createOrder,
      data: order.toJson(),
    );
    return ApiResponse.fromJson(
      response.data!,
      (json) => OrderReceiptModel.fromJson(json! as Map<String, dynamic>),
    ).requireData;
  }

  Future<List<OrderSummaryModel>> getMyOrders() async {
    final response = await _dio.get<Map<String, dynamic>>(Endpoints.myOrders);
    return ApiResponse.fromJson(
      response.data!,
      OrderSummaryModel.listFromJson,
    ).requireData;
  }

  Future<OrderDetailsModel> getDetails(int orderId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      Endpoints.orderDetails(orderId),
    );
    return ApiResponse.fromJson(
      response.data!,
      (json) => OrderDetailsModel.fromJson(json! as Map<String, dynamic>),
    ).requireData;
  }
}
