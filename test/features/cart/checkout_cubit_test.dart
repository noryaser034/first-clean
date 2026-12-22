import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/cart/presentation/checkout_messages.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_cubit.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_state.dart';
import 'package:first_clean/features/cart/presentation/cubits/checkout_status.dart';
import 'package:first_clean/features/cart/presentation/cubits/coupon_stage.dart';
import 'package:first_clean/features/orders/domain/entities/new_order.dart';
import 'package:first_clean/features/orders/domain/entities/new_order_item.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';
import 'package:first_clean/features/orders/domain/repositories/orders_repository.dart';
import 'package:first_clean/features/orders/domain/usecases/place_order.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import '../../support/checkout_fixtures.dart';

class _FakeRepository extends Fake implements OrdersRepository {
  final sent = <NewOrder>[];
  Either<Failure, OrderReceipt> reply = const Right(receipt);

  @override
  Future<Either<Failure, OrderReceipt>> create(NewOrder order) async {
    sent.add(order);
    return reply;
  }
}

void main() {
  late _FakeRepository repository;
  late CheckoutCubit checkout;
  final lines = [cartLine(1, 25, 2)];

  setUp(() {
    repository = _FakeRepository();
    checkout = CheckoutCubit(PlaceOrder(repository));
  });
  tearDown(() => checkout.close());

  test('sends an empty coupon and the cart lines', () async {
    await checkout.placeOrder(lines, 5);
    expect(
      repository.sent.single,
      const NewOrder(
        addressID: 5,
        couponCode: '',
        items: [NewOrderItem(itemServiceID: 1, quantity: 2)],
      ),
    );
    expect(checkout.state.status, const CheckoutStatus.placed(receipt));
  });

  final dynamicLines = [
    cartLine(1, 25, 2),
    cartLine(3, 0, 1).copyWith(isDynamicPrice: true),
  ];

  test('a dynamic line needs the agreement before it is sent', () async {
    await checkout.placeOrder(dynamicLines, 5);
    expect(repository.sent, isEmpty);
    expect(checkout.state.status, const CheckoutStatus.idle());
    checkout.agreeToDynamicPricing(agreed: true);
    await checkout.placeOrder(dynamicLines, 5);
    expect(repository.sent.single.agreedToDynamicPricing, isTrue);
    expect(repository.sent.single.items, hasLength(2));
  });

  test('sends false when the cart has no dynamic line', () async {
    checkout.agreeToDynamicPricing(agreed: true);
    await checkout.placeOrder(lines, 5);
    expect(repository.sent.single.agreedToDynamicPricing, isFalse);
  });

  test('keeps the agreement when the coupon is cancelled', () {
    checkout
      ..agreeToDynamicPricing(agreed: true)
      ..changeCoupon('SAVE')
      ..cancelCoupon();
    expect(checkout.state.agreedToDynamicPricing, isTrue);
    expect(checkout.state.couponCode, isEmpty);
  });

  test('never places the same order twice', () async {
    await Future.wait([
      checkout.placeOrder(lines, 5),
      checkout.placeOrder(lines, 5),
    ]);
    await checkout.placeOrder(lines, 5);
    expect(repository.sent, hasLength(1));
  });

  test('marks a rejected coupon and lets the customer cancel it', () async {
    repository.reply = const Left(
      Failure.api(serverMessage: OrderErrors.invalidCoupon),
    );
    checkout
      ..changeCoupon(' SAVE10 ')
      ..applyCoupon();
    expect(checkout.state.couponStage, CouponStage.applied);
    await checkout.placeOrder(lines, 5);
    expect(repository.sent.single.couponCode, 'SAVE10');
    expect(checkout.state.couponStage, CouponStage.rejected);
    checkout.cancelCoupon();
    expect(checkout.state, const CheckoutState());
  });

  test('sends a typed coupon that was not applied', () async {
    checkout.changeCoupon('SAVE10');
    await checkout.placeOrder(lines, 5);
    expect(repository.sent.single.couponCode, 'SAVE10');
  });

  test('keeps the coupon applied after another failure', () async {
    repository.reply = const Left(Failure.network());
    checkout
      ..changeCoupon('SAVE10')
      ..applyCoupon();
    await checkout.placeOrder(lines, 5);
    expect(checkout.state.couponStage, CouponStage.applied);
    expect(checkout.state.isBusy, isFalse);
  });

  test('translates the server messages', () {
    for (final (message, arabic) in [
      (OrderErrors.addressNotFound, CartStrings.addressNotFound),
      (OrderErrors.unavailableItems, CartStrings.unavailableItems),
      (OrderErrors.invalidCoupon, CartStrings.invalidCoupon),
      (OrderErrors.invalidItem, CartStrings.invalidItem),
      ('Other', 'Other'),
    ]) {
      expect(CheckoutMessages.of(Failure.api(serverMessage: message)), arabic);
    }
  });
}
