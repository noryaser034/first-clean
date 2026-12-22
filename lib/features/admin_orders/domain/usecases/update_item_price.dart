import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateItemPrice {
  const UpdateItemPrice(this._repository);

  final AdminOrdersRepository _repository;

  Future<Either<Failure, Unit>> call(
    int orderId,
    int orderItemId,
    double newPrice,
  ) => _repository.updateItemPrice(orderId, orderItemId, newPrice);
}
