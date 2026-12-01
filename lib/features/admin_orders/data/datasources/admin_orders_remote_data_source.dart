import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/api_response.dart';
import 'package:first_clean/core/network/envelope.dart';
import 'package:first_clean/features/admin_orders/data/models/admin_order_details_model.dart';
import 'package:first_clean/features/admin_orders/data/models/admin_order_summary_model.dart';
import 'package:first_clean/features/admin_orders/data/models/created_order_model.dart';
import 'package:first_clean/features/admin_orders/data/models/offline_order_model.dart';
import 'package:first_clean/features/admin_orders/data/models/order_status_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AdminOrdersRemoteDataSource {
  const AdminOrdersRemoteDataSource(this._dio);

  static const _orderId = 'orderID';
  static const _orderItemId = 'orderItemID';
  static const _statusId = 'statusID';

  final Dio _dio;

  Future<List<AdminOrderSummaryModel>> getAll() =>
      _get(Endpoints.adminOrders, AdminOrderSummaryModel.listFromJson);

  Future<List<OrderStatusModel>> getStatuses() =>
      _get(Endpoints.adminOrderStatuses, OrderStatusModel.listFromJson);

  Future<List<OrderStatusModel>> getItemStatuses() =>
      _get(Endpoints.adminItemStatuses, OrderStatusModel.listFromJson);

  Future<AdminOrderDetailsModel> getDetails(int orderId) => _get(
    Endpoints.adminOrderDetails(orderId),
    (json) => AdminOrderDetailsModel.fromJson(json! as Map<String, dynamic>),
  );

  Future<void> updateStatus(int orderId, int statusId) => _put(
    Endpoints.adminUpdateOrderStatus,
    {_orderId: orderId, _statusId: statusId},
  );

  Future<void> updateItemStatus(int orderItemId, int statusId) => _put(
    Endpoints.adminUpdateItemStatus,
    {_orderItemId: orderItemId, _statusId: statusId},
  );

  Future<CreatedOrderModel> createOffline(OfflineOrderModel order) async {
    final response = await _dio.post<Map<String, dynamic>>(
      Endpoints.adminCreateOfflineOrder,
      data: order.toJson(),
    );
    return ApiResponse.fromJson(
      response.data!,
      (json) => CreatedOrderModel.fromJson(json! as Map<String, dynamic>),
    ).requireData;
  }

  Future<T> _get<T>(String path, T Function(Object? json) parse) async {
    final response = await _dio.get<Map<String, dynamic>>(path);
    return ApiResponse.fromJson(response.data!, parse).requireData;
  }

  Future<void> _put(String path, Map<String, int> body) async {
    final response = await _dio.put<Object?>(path, data: body);
    Envelope.accepted(response.data);
  }
}
