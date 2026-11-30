import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/orders/domain/entities/new_order.dart';
import 'package:first_clean/features/orders/domain/entities/order_details.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/domain/entities/order_summary.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class OrdersRepository {
  Future<Either<Failure, OrderReceipt>> create(NewOrder order);

  Future<Either<Failure, List<OrderSummary>>> getMyOrders();

  Future<Either<Failure, OrderDetails>> getDetails(int orderId);
}
