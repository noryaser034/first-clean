import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_sheet.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAdminOrder {
  const GetAdminOrder(this._repository);

  final AdminOrdersRepository _repository;

  Future<Either<Failure, AdminOrderSheet>> call(int orderId) async {
    final (details, orderStatuses, itemStatuses) = await (
      _repository.getDetails(orderId),
      _repository.getStatuses(),
      _repository.getItemStatuses(),
    ).wait;
    return details.map(
      (order) => AdminOrderSheet(
        details: order,
        orderStatuses: orderStatuses.getOrElse((_) => const []),
        itemStatuses: itemStatuses.getOrElse((_) => const []),
      ),
    );
  }
}
