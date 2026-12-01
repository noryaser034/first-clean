import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/orders/domain/entities/order_summary.dart';
import 'package:first_clean/features/orders/domain/repositories/orders_repository.dart';
import 'package:first_clean/features/orders/domain/usecases/get_my_orders.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import 'dart:async';

class _FakeRepository extends Fake implements OrdersRepository {
  final replies = <Completer<Either<Failure, List<OrderSummary>>>>[];

  @override
  Future<Either<Failure, List<OrderSummary>>> getMyOrders() {
    replies.add(Completer());
    return replies.last.future;
  }
}

OrderSummary _order(int id) =>
    OrderSummary(orderID: id, totalAmount: 10, statusName: 'جاري الاستلام');

void main() {
  late _FakeRepository repository;
  late OrdersCubit cubit;

  setUp(() {
    repository = _FakeRepository();
    cubit = OrdersCubit(GetMyOrders(repository));
  });
  tearDown(() => cubit.close());

  test('shows the newest order first', () async {
    final done = cubit.load();
    repository.replies.single.complete(Right([_order(3), _order(9)]));
    await done;
    expect(cubit.state, OrdersState.loaded([_order(9), _order(3)]));
  });

  test('keeps the list while refreshing and uses the latest reply', () async {
    final first = cubit.load();
    final second = cubit.load();
    repository.replies.last.complete(Right([_order(9)]));
    await second;
    repository.replies.first.complete(const Left(Failure.network()));
    await first;
    expect(cubit.state, OrdersState.loaded([_order(9)]));
    final refresh = cubit.load();
    expect(cubit.state, OrdersState.loaded([_order(9)]));
    repository.replies.last.complete(const Right([]));
    await refresh;
    expect(cubit.state, const OrdersState.loaded([]));
  });

  test('ignores a reply that arrives after a reset', () async {
    final done = cubit.load();
    cubit.reset();
    repository.replies.single.complete(Right([_order(9)]));
    await done;
    expect(cubit.state, const OrdersState.loading());
  });
}
