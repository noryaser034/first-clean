import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';
import 'package:first_clean/features/orders/presentation/order_strings.dart';

abstract final class OrderMessages {
  static String of(Failure failure) => switch (failure) {
    ApiFailure(serverMessage: OrderErrors.orderNotFound) =>
      OrderStrings.missingOrder,
    _ => failure.message,
  };
}
