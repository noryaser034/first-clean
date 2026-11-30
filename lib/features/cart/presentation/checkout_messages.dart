import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/cart/presentation/cart_strings.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';

abstract final class CheckoutMessages {
  static const _serverMessages = {
    OrderErrors.addressNotFound: CartStrings.addressNotFound,
    OrderErrors.unavailableItems: CartStrings.unavailableItems,
    OrderErrors.invalidCoupon: CartStrings.invalidCoupon,
    OrderErrors.invalidItem: CartStrings.invalidItem,
  };

  static String of(Failure failure) => switch (failure) {
    ApiFailure(:final serverMessage) =>
      _serverMessages[serverMessage] ?? serverMessage,
    TimeoutFailure() => CartStrings.uncertainOrder,
    _ => failure.message,
  };
}
