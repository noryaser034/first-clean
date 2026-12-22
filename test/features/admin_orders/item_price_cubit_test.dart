import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/update_item_price.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_price_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_price_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import '../../support/admin_order_fixtures.dart';

void main() {
  late FakeAdminOrders repository;
  late ItemPriceCubit cubit;

  setUp(() {
    repository = FakeAdminOrders();
    cubit = ItemPriceCubit(UpdateItemPrice(repository), 104, 202);
  });
  tearDown(() => cubit.close());

  test('sends the line price of the chosen item and finishes', () async {
    final done = cubit.save(150.5);
    expect(cubit.state, isA<ItemPriceSaving>());
    expect(repository.priceRequests, [(104, 202, 150.5)]);
    repository.priceReplies.single.complete(const Right(unit));
    await done;
    expect(cubit.state, isA<ItemPriceSaved>());
  });

  test('reports a failure and allows another try', () async {
    final first = cubit.save(10);
    repository.priceReplies.single.complete(const Left(Failure.server()));
    await first;
    expect(cubit.state, const ItemPriceState.failed(Failure.server()));
    final second = cubit.save(20);
    repository.priceReplies.last.complete(const Right(unit));
    await second;
    expect(repository.priceRequests, hasLength(2));
    expect(cubit.state, isA<ItemPriceSaved>());
  });

  test('ignores a second save while one is running or done', () async {
    final done = cubit.save(10);
    await cubit.save(20);
    repository.priceReplies.single.complete(const Right(unit));
    await done;
    await cubit.save(30);
    expect(repository.priceRequests, hasLength(1));
  });

  test('closing while saving is safe', () async {
    final done = cubit.save(10);
    await cubit.close();
    repository.priceReplies.single.complete(const Left(Failure.network()));
    await done;
  });
}
