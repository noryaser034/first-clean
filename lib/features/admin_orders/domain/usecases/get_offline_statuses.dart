import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOfflineStatuses {
  const GetOfflineStatuses(this._repository);

  final AdminOrdersRepository _repository;

  Future<Either<Failure, List<OrderStatus>>> call() =>
      _repository.getOfflineStatuses();
}
