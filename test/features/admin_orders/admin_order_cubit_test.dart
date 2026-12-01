import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_details.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/get_admin_order.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/update_item_status.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/update_order_status.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import 'dart:async';

const _details = AdminOrderDetails(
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

const _ready = OrderStatus(statusID: 4, statusName: 'جاهز');

class _FakeRepository extends Fake implements AdminOrdersRepository {
  final orderReplies = <Completer<Either<Failure, Unit>>>[];
  final itemReplies = <int, Completer<Either<Failure, Unit>>>{};
  Completer<Either<Failure, AdminOrderDetails>>? details;
  Either<Failure, List<OrderStatus>> statuses = const Right([_ready]);

  @override
  Future<Either<Failure, AdminOrderDetails>> getDetails(int orderId) =>
      details?.future ?? Future.value(const Right(_details));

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

void main() {
  late _FakeRepository repository;
  late AdminOrderCubit cubit;

  setUp(() async {
    repository = _FakeRepository();
    cubit = AdminOrderCubit(
      GetAdminOrder(repository),
      UpdateOrderStatus(repository),
      UpdateItemStatus(repository),
      104,
    );
    await cubit.load();
  });
  tearDown(() => cubit.close());

  AdminOrderLoaded loaded() => cubit.state as AdminOrderLoaded;
  String status() => loaded().sheet.details.statusName;
  String? item(int id) => loaded().sheet.details.itemStatus(id);

  test('changes the order at once and keeps it after success', () async {
    final done = cubit.changeStatus(_ready);
    expect(status(), 'جاهز');
    expect(loaded().isOrderPending, isTrue);
    repository.orderReplies.single.complete(const Right(unit));
    await done;
    expect(status(), 'جاهز');
    expect(loaded().isOrderPending, isFalse);
    expect(loaded().actionFailure, isNull);
  });

  test('rolls the order back and reports the failure', () async {
    final done = cubit.changeStatus(_ready);
    repository.orderReplies.single.complete(const Left(Failure.network()));
    await done;
    expect(status(), 'جاري الاستلام');
    expect(loaded().actionFailure, const Failure.network());
  });

  test('sends one change at a time and ignores the same status', () async {
    final done = cubit.changeStatus(_ready);
    await cubit.changeStatus(
      const OrderStatus(statusID: 1, statusName: 'جاري الاستلام'),
    );
    repository.orderReplies.single.complete(const Right(unit));
    await done;
    await cubit.changeStatus(_ready);
    expect(repository.orderReplies, hasLength(1));
  });

  test('a failed item does not undo the other item', () async {
    final first = cubit.changeItemStatus(201, _ready);
    final second = cubit.changeItemStatus(202, _ready);
    expect(loaded().pendingItems, {201, 202});
    repository.itemReplies[202]!.complete(const Right(unit));
    await second;
    repository.itemReplies[201]!.complete(const Left(Failure.server()));
    await first;
    expect(item(201), 'جاري الاستلام');
    expect(item(202), 'جاهز');
    expect(loaded().pendingItems, isEmpty);
    expect(loaded().actionFailure, const Failure.server());
  });

  test('a refresh started before a change cannot undo it', () async {
    repository.details = Completer();
    final refresh = cubit.load();
    final change = cubit.changeItemStatus(201, _ready);
    repository.itemReplies[201]!.complete(const Right(unit));
    await change;
    repository.details!.complete(const Right(_details));
    await refresh;
    expect(item(201), 'جاهز');
  });

  test('shows the order without statuses when they fail', () async {
    repository.statuses = const Left(Failure.server());
    await cubit.load();
    expect(loaded().sheet.orderStatuses, isEmpty);
    expect(status(), 'جاري الاستلام');
  });

  test('closing during a change is safe', () async {
    final done = cubit.changeStatus(_ready);
    await cubit.close();
    repository.orderReplies.single.complete(const Left(Failure.network()));
    await done;
  });
}
