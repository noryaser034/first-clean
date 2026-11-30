import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/orders/domain/entities/order_details.dart';
import 'package:first_clean/features/orders/domain/repositories/orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOrderDetails {
  const GetOrderDetails(this._repository);

  final OrdersRepository _repository;

  Future<Either<Failure, OrderDetails>> call(int orderId) =>
      _repository.getDetails(orderId);
}
