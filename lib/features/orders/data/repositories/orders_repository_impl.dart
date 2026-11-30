import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/features/orders/data/datasources/orders_remote_data_source.dart';
import 'package:first_clean/features/orders/data/models/new_order_model.dart';
import 'package:first_clean/features/orders/domain/entities/new_order.dart';
import 'package:first_clean/features/orders/domain/entities/order_details.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/domain/entities/order_summary.dart';
import 'package:first_clean/features/orders/domain/repositories/orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OrdersRepository)
class OrdersRepositoryImpl implements OrdersRepository {
  const OrdersRepositoryImpl(this._remote);

  final OrdersRemoteDataSource _remote;

  @override
  Future<Either<Failure, OrderReceipt>> create(NewOrder order) => guard(
    () async =>
        (await _remote.create(NewOrderModel.fromEntity(order))).toEntity(),
  );

  @override
  Future<Either<Failure, List<OrderSummary>>> getMyOrders() => guard(() async {
    final models = await _remote.getMyOrders();
    return [for (final model in models) model.toEntity()];
  });

  @override
  Future<Either<Failure, OrderDetails>> getDetails(int orderId) =>
      guard(() async => (await _remote.getDetails(orderId)).toEntity());
}
