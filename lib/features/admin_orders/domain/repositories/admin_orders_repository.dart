import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_details.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';
import 'package:first_clean/features/admin_orders/domain/entities/offline_order.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AdminOrdersRepository {
  Future<Either<Failure, List<AdminOrderSummary>>> getAll();

  Future<Either<Failure, List<OrderStatus>>> getStatuses();

  Future<Either<Failure, List<OrderStatus>>> getItemStatuses();

  Future<Either<Failure, AdminOrderDetails>> getDetails(int orderId);

  Future<Either<Failure, Unit>> updateStatus(int orderId, int statusId);

  Future<Either<Failure, Unit>> updateItemStatus(int orderItemId, int statusId);

  Future<Either<Failure, int>> createOffline(OfflineOrder order);
}
