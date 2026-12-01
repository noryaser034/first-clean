import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/offline_order.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class CreateOfflineOrder {
  const CreateOfflineOrder(this._repository);

  final AdminOrdersRepository _repository;

  Future<Either<Failure, int>> call(OfflineOrder order) =>
      _repository.createOffline(order);
}
