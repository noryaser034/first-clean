import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/features/admin_orders/data/datasources/admin_orders_remote_data_source.dart';
import 'package:first_clean/features/admin_orders/data/models/offline_order_model.dart';
import 'package:first_clean/features/admin_orders/data/models/order_status_model.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_details.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';
import 'package:first_clean/features/admin_orders/domain/entities/offline_order.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_tag.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AdminOrdersRepository)
class AdminOrdersRepositoryImpl implements AdminOrdersRepository {
  const AdminOrdersRepositoryImpl(this._remote);

  final AdminOrdersRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<AdminOrderSummary>>> getAll() => guard(() async {
    final models = await _remote.getAll();
    return [for (final model in models) model.toEntity()];
  });

  @override
  Future<Either<Failure, List<OrderStatus>>> getStatuses() =>
      _statuses(_remote.getStatuses);

  @override
  Future<Either<Failure, List<OrderStatus>>> getOfflineStatuses() =>
      _statuses(_remote.getOfflineStatuses);

  @override
  Future<Either<Failure, List<OrderStatus>>> getItemStatuses() =>
      _statuses(_remote.getItemStatuses);

  @override
  Future<Either<Failure, AdminOrderDetails>> getDetails(int orderId) =>
      guard(() async => (await _remote.getDetails(orderId)).toEntity());

  @override
  Future<Either<Failure, Unit>> updateStatus(int orderId, int statusId) =>
      guard(() async {
        await _remote.updateStatus(orderId, statusId);
        return unit;
      });

  @override
  Future<Either<Failure, Unit>> updateItemStatus(
    int orderItemId,
    int statusId,
  ) => guard(() async {
    await _remote.updateItemStatus(orderItemId, statusId);
    return unit;
  });

  @override
  Future<Either<Failure, Unit>> updateItemPrice(
    int orderId,
    int orderItemId,
    double newPrice,
  ) => guard(() async {
    await _remote.updateItemPrice(orderId, orderItemId, newPrice);
    return unit;
  });

  @override
  Future<Either<Failure, List<OrderTag>>> getAvailableTags() => guard(() async {
    final models = await _remote.getAvailableTags();
    return [for (final model in models) model.toEntity()];
  });

  @override
  Future<Either<Failure, Unit>> createTag(String tagCode) => guard(() async {
    await _remote.createTag(tagCode);
    return unit;
  });

  @override
  Future<Either<Failure, Unit>> assignTag(int orderItemId, int tagId) =>
      guard(() async {
        await _remote.assignTag(orderItemId, tagId);
        return unit;
      });

  @override
  Future<Either<Failure, int>> createOffline(OfflineOrder order) =>
      guard(() async {
        final model = OfflineOrderModel.fromEntity(order);
        return (await _remote.createOffline(model)).orderID;
      });

  Future<Either<Failure, List<OrderStatus>>> _statuses(
    Future<List<OrderStatusModel>> Function() request,
  ) => guard(() async {
    final models = await request();
    return [for (final model in models) model.toEntity()];
  });
}
