import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/orders/domain/entities/new_order.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/domain/repositories/orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class PlaceOrder {
  const PlaceOrder(this._repository);

  final OrdersRepository _repository;

  Future<Either<Failure, OrderReceipt>> call(NewOrder order) =>
      _repository.create(order);
}
