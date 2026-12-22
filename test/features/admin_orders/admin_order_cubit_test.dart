import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/get_admin_order.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/update_item_status.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/update_order_status.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_order_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import '../../support/admin_order_fixtures.dart';

import 'dart:async';

void main() {
  late FakeAdminOrders repository;
  late FakeCatalog catalog;
  late AdminOrderCubit cubit;

  setUp(() async {
    repository = FakeAdminOrders();
    catalog = FakeCatalog();
    cubit = AdminOrderCubit(
      GetAdminOrder(repository, catalog),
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
    final done = cubit.changeStatus(readyStatus);
    expect(status(), 'جاري التسليم');
    expect(loaded().isOrderPending, isTrue);
    repository.orderReplies.single.complete(const Right(unit));
    await done;
    expect(status(), 'جاري التسليم');
    expect(loaded().isOrderPending, isFalse);
    expect(loaded().actionFailure, isNull);
  });

  test('rolls the order back and reports the failure', () async {
    final done = cubit.changeStatus(readyStatus);
    repository.orderReplies.single.complete(const Left(Failure.network()));
    await done;
    expect(status(), 'جاري الاستلام');
    expect(loaded().actionFailure, const Failure.network());
  });

  test('sends one change at a time and ignores the same status', () async {
    final done = cubit.changeStatus(readyStatus);
    await cubit.changeStatus(
      const OrderStatus(statusID: 1, statusName: 'جاري الاستلام'),
    );
    repository.orderReplies.single.complete(const Right(unit));
    await done;
    await cubit.changeStatus(readyStatus);
    expect(repository.orderReplies, hasLength(1));
  });

  test('a failed item does not undo the other item', () async {
    final first = cubit.changeItemStatus(201, readyStatus);
    final second = cubit.changeItemStatus(202, readyStatus);
    expect(loaded().pendingItems, {201, 202});
    repository.itemReplies[202]!.complete(const Right(unit));
    await second;
    repository.itemReplies[201]!.complete(const Left(Failure.server()));
    await first;
    expect(item(201), 'جاري الاستلام');
    expect(item(202), 'جاري التسليم');
    expect(loaded().pendingItems, isEmpty);
    expect(loaded().actionFailure, const Failure.server());
  });

  test('a refresh started before a change cannot undo it', () async {
    repository.details = Completer();
    final refresh = cubit.load();
    final change = cubit.changeItemStatus(201, readyStatus);
    repository.itemReplies[201]!.complete(const Right(unit));
    await change;
    repository.details!.complete(const Right(orderSheetDetails));
    await refresh;
    expect(item(201), 'جاري التسليم');
  });

  test('shows the order without item statuses when they fail', () async {
    repository.statuses = const Left(Failure.server());
    await cubit.load();
    expect(loaded().sheet.itemStatuses, isEmpty);
    expect(status(), 'جاري الاستلام');
  });

  test('marks only the dynamic services of the catalog', () {
    expect(loaded().sheet.dynamicItemIds, {202});
  });

  test('shows no price actions when the catalog fails', () async {
    catalog.items = const Left(Failure.server());
    await cubit.load();
    expect(loaded().sheet.dynamicItemIds, isEmpty);
    expect(status(), 'جاري الاستلام');
  });

  test('closing during a change is safe', () async {
    final done = cubit.changeStatus(readyStatus);
    await cubit.close();
    repository.orderReplies.single.complete(const Left(Failure.network()));
    await done;
  });
}
