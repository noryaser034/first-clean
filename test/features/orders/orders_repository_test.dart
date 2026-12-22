import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/features/orders/data/datasources/orders_remote_data_source.dart';
import 'package:first_clean/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:first_clean/features/orders/domain/entities/new_order.dart';
import 'package:first_clean/features/orders/domain/entities/new_order_item.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/checkout_fixtures.dart';
import '../../support/fake_adapter.dart';

void main() {
  OrdersRepositoryImpl repository(FakeAdapter adapter) => OrdersRepositoryImpl(
    OrdersRemoteDataSource(DioFactory.create([])..httpClientAdapter = adapter),
  );

  const order = NewOrder(
    addressID: 5,
    couponCode: '',
    items: [NewOrderItem(itemServiceID: 1, quantity: 2)],
  );

  test('sends the order and reads the receipt', () async {
    final adapter = FakeAdapter({
      Endpoints.createOrder: (status: 200, body: envelope(receiptJson)),
    });
    final result = await repository(adapter).create(order);
    expect(result.toNullable(), receipt);
    expect(adapter.sent[Endpoints.createOrder], {
      'addressID': 5,
      'couponCode': '',
      'items': [
        {'itemServiceID': 1, 'quantity': 2},
      ],
      'agreedToDynamicPricing': false,
    });
  });

  test('sends the dynamic pricing agreement', () async {
    final adapter = FakeAdapter({
      Endpoints.createOrder: (status: 200, body: envelope(receiptJson)),
    });
    await repository(adapter)
        .create(order.copyWith(agreedToDynamicPricing: true));
    final body = adapter.sent[Endpoints.createOrder]! as Map;
    expect(body['agreedToDynamicPricing'], isTrue);
  });

  test('keeps the server message of a 400', () async {
    final adapter = FakeAdapter({
      Endpoints.createOrder: (
        status: 400,
        body: {'message': OrderErrors.invalidCoupon, 'data': null},
      ),
    });
    final result = await repository(adapter).create(order);
    expect(
      result.getLeft().toNullable(),
      const Failure.api(serverMessage: OrderErrors.invalidCoupon),
    );
  });

  test('finds the nearest delivery date', () async {
    final adapter = FakeAdapter({
      Endpoints.orderDetails(104): (status: 200, body: envelope(detailsJson)),
    });
    final result = await repository(adapter).getDetails(104);
    final details = result.toNullable()!;
    expect(details.receipt, receipt);
    expect(details.nearestDelivery, DateTime.utc(2026, 11, 29, 17).toLocal());
  });
}
