import 'dart:async';

import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_details.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

const orderSheetDetails = AdminOrderDetails(
  receipt: OrderReceipt(
    orderID: 104,
    subTotal: 65,
    discountAmount: 0,
    totalAmount: 65,
  ),
  statusName: 'جاري الاستلام',
  items: [
    OrderItem(
      orderItemID: 201,
      itemName: 'قميص',
      serviceName: 'كوي',
      quantity: 2,
      unitPrice: 10,
      subTotal: 20,
      statusName: 'جاري الاستلام',
    ),
    OrderItem(
      orderItemID: 202,
      itemName: 'قميص',
      serviceName: 'غسيل',
      quantity: 1,
      unitPrice: 10,
      subTotal: 10,
      statusName: 'جاري الاستلام',
    ),
  ],
);

const readyStatus = OrderStatus(statusID: 3, statusName: 'جاري التسليم');

class FakeAdminOrders extends Fake implements AdminOrdersRepository {
  final orderReplies = <Completer<Either<Failure, Unit>>>[];
  final itemReplies = <int, Completer<Either<Failure, Unit>>>{};
  Completer<Either<Failure, AdminOrderDetails>>? details;
  Either<Failure, List<OrderStatus>> statuses = const Right([readyStatus]);

  @override
  Future<Either<Failure, AdminOrderDetails>> getDetails(int orderId) =>
      details?.future ?? Future.value(const Right(orderSheetDetails));

  @override
  Future<Either<Failure, List<OrderStatus>>> getStatuses() async => statuses;

  @override
  Future<Either<Failure, List<OrderStatus>>> getItemStatuses() async =>
      statuses;

  @override
  Future<Either<Failure, Unit>> updateStatus(int orderId, int statusId) {
    orderReplies.add(Completer());
    return orderReplies.last.future;
  }

  @override
  Future<Either<Failure, Unit>> updateItemStatus(int itemId, int statusId) =>
      (itemReplies[itemId] = Completer()).future;
}
