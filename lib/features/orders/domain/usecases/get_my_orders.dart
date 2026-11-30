import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/orders/domain/entities/order_summary.dart';
import 'package:first_clean/features/orders/domain/repositories/orders_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetMyOrders {
  const GetMyOrders(this._repository);

  final OrdersRepository _repository;

  Future<Either<Failure, List<OrderSummary>>> call() async {
    final result = await _repository.getMyOrders();
    return result.map(
      (orders) => [...orders]..sort((a, b) => b.orderID.compareTo(a.orderID)),
    );
  }
}
