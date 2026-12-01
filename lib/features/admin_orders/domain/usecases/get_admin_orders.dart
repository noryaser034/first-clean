import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_orders_overview.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAdminOrders {
  const GetAdminOrders(this._repository);

  final AdminOrdersRepository _repository;

  Future<Either<Failure, AdminOrdersOverview>> call() async {
    final (orders, statuses) = await (
      _repository.getAll(),
      _repository.getStatuses(),
    ).wait;
    return orders.map(
      (all) => AdminOrdersOverview(
        orders: [...all]..sort((a, b) => b.orderID.compareTo(a.orderID)),
        statuses: statuses.getOrElse((_) => const []),
      ),
    );
  }
}
